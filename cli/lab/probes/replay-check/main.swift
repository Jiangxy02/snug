// 有界投递探针：只处理父/子诊断进程的合成鼠标事件，所有目标事件最终被 default sink 吞掉。
// 子进程必须收到 GO 才能投递；先安装保护监听，再投递成对事件；不匹配其它进程的输入。
import ApplicationServices
import CoreGraphics
import Darwin
import Foundation

let snug: Int64 = 0x534E_5547
let eventTypes: [CGEventType] = [.leftMouseDown, .leftMouseUp]
let mask = eventTypes.reduce(CGEventMask(0)) { $0 | (CGEventMask(1) << $1.rawValue) }
let args = CommandLine.arguments
let isEmitter = args.count > 1 && args[1] == "--emitter"
let base: Int64 = isEmitter ? Int64(args[2])! : Int64(10_000 + arc4random_uniform(10_000))
let stamp: UInt64 = isEmitter ? UInt64(args[3])! : UInt64(ProcessInfo.processInfo.systemUptime * 1e9)
let ownPID = Int64(getpid())
setvbuf(stdout, nil, _IOLBF, 0)

func log(_ stage: String, _ event: CGEvent) {
    print("\(stage) marker=\(event.getIntegerValueField(.eventSourceUserData)) source.userData=\(CGEventSource(event: event).map { String($0.userData) } ?? "nil") sourcePID=\(event.getIntegerValueField(.eventSourceUnixProcessID)) type=\(event.type.rawValue) ts=\(event.timestamp) number=\(event.getIntegerValueField(.mouseEventNumber))")
}
func initialEvents(groups: Range<Int>) -> (sources: [CGEventSource], events: [CGEvent]) {
    let point = CGEvent(source: nil)?.location ?? .zero
    var sources: [CGEventSource] = []
    var events: [CGEvent] = []
    for group in groups {
        guard let source = CGEventSource(stateID: .privateState) else { fatalError("source allocation") }
        source.userData = 100
        sources.append(source)
        for (offset, type) in eventTypes.enumerated() {
            guard let event = CGEvent(mouseEventSource: source, mouseType: type,
                                      mouseCursorPosition: point, mouseButton: .left) else { fatalError("event allocation") }
            let index = group * 2 + offset
            event.setIntegerValueField(.mouseEventNumber, value: base + Int64(index))
            precondition(event.getIntegerValueField(.mouseEventNumber) == base + Int64(index), "唯一编号必须在系统保留范围内")
            event.setIntegerValueField(.mouseEventClickState, value: 1)
            event.timestamp = stamp + UInt64(index)
            event.flags = []
            events.append(event)
        }
    }
    return (sources, events)
}

if isEmitter {
    print("EMITTER ready pid=\(ownPID); waiting for protected GO")
    guard readLine() == "GO" else { exit(0) }
    let fixture = initialEvents(groups: 3..<6)
    for event in fixture.events {
        log("emitter original post", event)
        event.post(tap: .cgSessionEventTap)
    }
    print("POSTED")
    // 保留跨进程私有源，直到父进程结束；不会继续投递。
    _ = readLine()
    withExtendedLifetime(fixture.sources) {}
    print("EMITTER finished, paired down/up only")
    exit(0)
}

final class Probe {
    let child = Process()
    let gate = Pipe()
    let replies = Pipe()
    var childOutput = ""
    var sink: CFMachPort?
    var upstream: CFMachPort?
    var childPID: Int64 = 0
    var sent = [Int](repeating: 1, count: 12)
    var seen = [Int](repeating: 0, count: 12)
    var sunk = [Int](repeating: 0, count: 12)
    var firstReceivedStamp = [UInt64?](repeating: nil, count: 12)
    var held: [Int: CGEvent] = [:]
    var sinkOrder: [Int] = []
    var failures = 0
    var disabled = false
    let replaySource = CGEventSource(stateID: .privateState)!

    init() { replaySource.userData = snug }
    var allowedPIDs: Set<Int64> { [ownPID, childPID] }
    func numberIndex(_ event: CGEvent) -> Int? {
        let number = event.getIntegerValueField(.mouseEventNumber) - base
        if number >= 0 && number < 12 { return Int(number) }
        return nil
    }
    func isOwn(_ event: CGEvent) -> Bool {
        allowedPIDs.contains(event.getIntegerValueField(.eventSourceUnixProcessID))
    }
    func safeToPost() -> Bool {
        !disabled && sink.map { CGEvent.tapIsEnabled(tap: $0) } == true
            && upstream.map { CGEvent.tapIsEnabled(tap: $0) } == true
    }
    func handle(_ proxy: CGEventTapProxy, _ type: CGEventType, _ event: CGEvent, sinkStage: Bool) -> Unmanaged<CGEvent>? {
        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            disabled = true
            failures += 1
            print("ABORT tap disabled; no further posts")
            if let tap = sinkStage ? sink : upstream { CGEvent.tapEnable(tap: tap, enable: true) }
            return Unmanaged.passUnretained(event)
        }
        guard isOwn(event) else { return Unmanaged.passUnretained(event) }
        // 只吞本诊断父/子进程；即使唯一字段丢失也不能让本实验输入漏到 App。
        guard let index = numberIndex(event) else {
            failures += 1
            disabled = true
            log("ABORT own-PID ID lost, protective swallow", event)
            return nil
        }
        let route = (index / 2) % 3
        let origin = index < 6 ? "same-process" : "child-process"
        if sinkStage {
            sunk[index] += 1
            sinkOrder.append(index)
            if event.getIntegerValueField(.eventSourceUserData) != snug { failures += 1 }
            log("SINK \(origin) route=\(route) swallowed", event)
            return nil
        }
        if firstReceivedStamp[index] == nil { firstReceivedStamp[index] = event.timestamp }
        seen[index] += 1
        log("UPSTREAM \(origin) route=\(route) visit=\(seen[index])", event)
        if seen[index] > 1 && event.getIntegerValueField(.eventSourceUserData) == snug {
            return Unmanaged.passUnretained(event)
        }
        let group = index / 2
        if index % 2 == 0 {
            held[group] = event.copy()
            log("HOLD down copy until later up callback", event)
            return nil
        }
        guard let down = held.removeValue(forKey: group), let up = event.copy(),
              sent[index - 1] < 3, sent[index] < 3, safeToPost() else {
            failures += 1
            log("BOUND or missing held down; swallowed", event)
            return nil
        }
        for (copyIndex, copy) in [(index - 1, down), (index, up)] {
            if route == 1 { copy.setSource(replaySource) }
            if route != 2 { copy.setIntegerValueField(.eventSourceUserData, value: snug) }
            sent[copyIndex] += 1
            log("REPLAY held-pair \(origin) route=\(route) pre-post", copy)
            if route == 2 {
                TouchEvents.post(copy, after: proxy)
            } else {
                copy.post(tap: .cgSessionEventTap)
            }
        }
        return nil
    }
    /// 子进程输出很小；非阻塞读取避免调度暂停的子进程把父进程卡在 ACK 上。
    func readChildOutput() -> Bool {
        var bytes = [UInt8](repeating: 0, count: 4096)
        while true {
            let count = read(replies.fileHandleForReading.fileDescriptor, &bytes, bytes.count)
            if count > 0 {
                let data = Data(bytes.prefix(count))
                FileHandle.standardOutput.write(data)
                childOutput += String(decoding: data, as: UTF8.self)
            } else {
                if count < 0 && errno != EAGAIN && errno != EWOULDBLOCK {
                    failures += 1
                    print("FAIL reading emitter acknowledgement: errno=\(errno)")
                }
                break
            }
        }
        return childOutput.split(separator: "\n").contains("POSTED")
    }

    /// 撤监听前必须停止这个唯一的外部事件源；暂停中的子进程也不能在父进程退出后继续投递。
    func finishEmitter() {
        let posted = readChildOutput()
        if !posted { failures += 1; print("FAIL emitter did not acknowledge all posts before deadline") }
        gate.fileHandleForWriting.write(Data("DONE\n".utf8))
        // 正常子进程可退出；若被暂停，SIGKILL 也会生效，不让等待扩成无界阻塞。
        CFRunLoopRunInMode(.defaultMode, 0.05, false)
        if child.isRunning {
            let result = kill(child.processIdentifier, SIGKILL)
            if result != 0 && errno != ESRCH {
                failures += 1
                print("FAIL stopping owned emitter: errno=\(errno)")
            }
        }
        child.waitUntilExit()
        _ = readChildOutput()
        // 此时子进程已退出，不可能再入队；保护仍在，排空已入队的有限事件。
        CFRunLoopRunInMode(.defaultMode, 0.20, false)
        print("EMITTER confirmed stopped before removing protection")
    }

    func start() throws {

        // 只查询已有授权，不弹授权请求；任一前提不满足时，不启动 emitter、不投递。
        let trusted = AXIsProcessTrusted()
        let listening = CGPreflightListenEventAccess()
        let posting = CGPreflightPostEventAccess()
        print("PERMISSIONS AX=\(trusted) listen=\(listening) post=\(posting)")
        guard trusted && listening && posting else {
            throw NSError(domain: "probe permission unavailable: NO EVENTS POSTED", code: 4)
        }

        child.executableURL = URL(fileURLWithPath: args[0])
        child.arguments = ["--emitter", String(base), String(stamp)]
        child.standardInput = gate
        child.standardOutput = replies
        let replyFD = replies.fileHandleForReading.fileDescriptor
        guard fcntl(replyFD, F_SETFL, fcntl(replyFD, F_GETFL) | O_NONBLOCK) == 0 else {
            throw NSError(domain: "probe ACK channel unavailable: NO EVENTS POSTED", code: 5)
        }
        child.standardError = FileHandle.standardError
        try child.run()
        childPID = Int64(child.processIdentifier)
        let context = Unmanaged.passUnretained(self).toOpaque()
        sink = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .tailAppendEventTap, options: .defaultTap,
                                 eventsOfInterest: mask, callback: { proxy, type, event, context in
            Unmanaged<Probe>.fromOpaque(context!).takeUnretainedValue().handle(proxy, type, event, sinkStage: true)
        }, userInfo: context)
        upstream = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
                                     eventsOfInterest: mask, callback: { proxy, type, event, context in
            Unmanaged<Probe>.fromOpaque(context!).takeUnretainedValue().handle(proxy, type, event, sinkStage: false)
        }, userInfo: context)
        guard let sink, let upstream else { throw NSError(domain: "probe sink unavailable: NO EVENTS POSTED", code: 1) }
        for tap in [sink, upstream] {
            CFRunLoopAddSource(CFRunLoopGetCurrent(), CFMachPortCreateRunLoopSource(nil, tap, 0), .commonModes)
            CGEvent.tapEnable(tap: tap, enable: true)
        }
        guard safeToPost() else { throw NSError(domain: "probe sink not enabled: NO EVENTS POSTED", code: 2) }
        print("PROTECTION installed+enabled parentPID=\(ownPID) childPID=\(childPID); 12 unique event IDs; max 3 posts per ID; deadline 5s")
        let fixture = initialEvents(groups: 0..<3)
        // 同一轮之前再核实保护状态，所有原始 down/up 成对一次性入队。
        guard safeToPost() else { throw NSError(domain: "probe protection lost: NO EVENTS POSTED", code: 3) }
        for event in fixture.events {
            log("parent original post", event)
            event.post(tap: .cgSessionEventTap)
        }
        gate.fileHandleForWriting.write(Data("GO\n".utf8))
        // 为子进程退出和保护下排空预留 0.25 秒，总 run-loop 预算仍为 5 秒。
        CFRunLoopRunInMode(.defaultMode, 4.75, false)
        finishEmitter()
        withExtendedLifetime(fixture.sources) {}
        for tap in [upstream, sink] {
            CGEvent.tapEnable(tap: tap, enable: false)
            CFMachPortInvalidate(tap)
        }
        print("OBSERVED sink order=\(sinkOrder)")
        print("OBSERVED first callback timestamps=\(firstReceivedStamp)")
        for group in 0..<6 {
            if let down = sinkOrder.firstIndex(of: group * 2), let up = sinkOrder.firstIndex(of: group * 2 + 1) {
                if down >= up { failures += 1 }
            } else { failures += 1 }
        }
        if sunk != [Int](repeating: 1, count: 12) { failures += 1 }
        // 普通 post 回到上游一次；生产 proxy 路线必须完全绕过自身监听。
        let expectedVisits = [2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 1, 1]
        if seen != expectedVisits { failures += 1; print("FAIL unexpected upstream visits") }
        if sent != [Int](repeating: 2, count: 12) { failures += 1; print("FAIL unexpected replay count") }
        if !held.isEmpty { failures += 1; print("FAIL unfinished held press") }

        print("RESULT visits=\(seen) sink=\(sunk) posts=\(sent) boundedFailures=\(failures); no non-probe PID handled")
    }
}
let probe = Probe()
do { try probe.start() }
catch {
    print("ABORT \(error)")
    probe.gate.fileHandleForWriting.write(Data("ABORT\n".utf8))
    exit(2)
}
exit(probe.failures == 0 ? 0 : 1)
