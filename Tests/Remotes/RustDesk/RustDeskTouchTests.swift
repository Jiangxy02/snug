import CoreGraphics
import Foundation
import RemoteRustDesk
import SnugCore
import Testing

private let phone = TouchRegion(frame: CGRect(x: 0, y: 0, width: 540, height: 1080), scale: 1)
private func e(_ kind: PointerEvent.Kind, _ x: Double, _ y: Double, _ time: Double) -> PointerEvent {
    PointerEvent(kind, at: CGPoint(x: x, y: y), time: time)
}
private func e(_ kind: PointerEvent.Kind, _ time: Double) -> PointerEvent {
    e(kind, 100, 300, time)
}
private func commands(_ step: TouchStep) -> [TouchCommand] {
    step.actions.compactMap { if case .perform(let command, _) = $0 { command } else { nil } }
}
private func phases(_ step: TouchStep) -> [ScrollPhase] {
    commands(step).compactMap { if case .scroll(let scroll) = $0 { scroll.phase } else { nil } }
}

private struct Recording {
    let event: PointerEvent
    let clicks: Int?

    static func load() throws -> [Self] {
        let url = try #require(Bundle.module.url(forResource: "ios-touch-mode-20261201", withExtension: "log", subdirectory: "Fixtures"))
        let kinds: [Substring: PointerEvent.Kind] = ["move": .move, "Ldown": .leftDown, "Ldrag": .leftDrag, "Lup": .leftUp]
        return try String(contentsOf: url, encoding: .utf8).split(separator: "\n").map { line in
            let fields = line.split(separator: " ")
            #expect(fields.count >= 4)
            let time = try #require(Double(fields[0]))
            let kind = try #require(kinds[fields[1]])
            let xy = fields[2].dropFirst().dropLast().split(separator: ",")
            #expect(xy.count == 2)
            let x = try #require(Double(xy[0])), y = try #require(Double(xy[1]))
            #expect(fields.last == "ud=100")
            let clicks = fields.first { $0.hasPrefix("clicks=") }.flatMap { Int($0.dropFirst(7)) }
            return Self(event: PointerEvent(kind, at: CGPoint(x: x, y: y), time: time), clicks: clicks)
        }
    }
}

@Suite("RustDesk Touch mode：真实按下后识别滑动")
struct RustDeskTouchTests {
    @Test("监听左键与move；未按下的移动、孤立拖动和孤立抬起不生成输入")
    func requiresRealPress() {
        #expect(RustDeskTouch.consumes == [.leftDown, .leftDrag, .leftUp, .move])
        var touch = RustDeskTouch()
        for event in [e(.move, 0), e(.leftDrag, 0.1), e(.leftUp, 0.2)] {
            #expect(touch.normalize(event) == .ignored)
        }
        let down = touch.normalize(e(.leftDown, 1))
        #expect(down.current?.kind == .press)
        #expect(down.before.isEmpty)
        #expect(touch.normalize(e(.move, 1.1)) == .ignored)
        let up = touch.normalize(e(.leftUp, 1.2))
        #expect(up.current?.kind == .release)
        #expect(touch.normalize(e(.leftUp, 1.3)) == .ignored)
    }

    @Test("真实按下后的变位置move加入拖动，同位置与空闲move旁路")
    func pressedMovesJoinDragSequence() {
        var touch = RustDeskTouch()
        #expect(touch.normalize(e(.move, 100, 280, 0.9)) == .ignored)
        #expect(touch.normalize(e(.leftDown, 1)).current?.kind == .press)
        #expect(touch.normalize(e(.move, 1.1)) == .ignored)
        let first = touch.normalize(e(.move, 100, 340, 1.2))
        #expect(first.before == [TouchInput(.recognized(.slide), at: CGPoint(x: 100, y: 340), time: 1.2)])
        #expect(first.current == TouchInput(.drag, at: CGPoint(x: 100, y: 340), time: 1.2))
        let mixed = touch.normalize(e(.leftDrag, 100, 360, 1.3))
        #expect(mixed.before.isEmpty)
        #expect(mixed.current?.kind == .drag)
        #expect(touch.normalize(e(.move, 100, 360, 1.4)) == .ignored)
        #expect(touch.normalize(e(.leftUp, 100, 360, 1.5)).current?.kind == .release)
        #expect(touch.normalize(e(.move, 100, 400, 1.6)) == .ignored)

        var pipeline = TouchPipeline(normalizers: [RustDeskTouch.self])
        #expect(pipeline.take(e(.move, 100, 280, 0.9), from: 0, regions: [phone]) == .pass)
        _ = pipeline.take(e(.leftDown, 1), from: 0, regions: [phone])
        #expect(pipeline.take(e(.move, 1.1), from: 0, regions: [phone]) == .pass)
        let moved = pipeline.take(e(.move, 100, 340, 1.2), from: 0, regions: [phone])
        #expect(phases(moved) == [.began, .changed])
        #expect(!moved.passOriginal)
        let dragged = pipeline.take(e(.leftDrag, 100, 360, 1.3), from: 0, regions: [phone])
        #expect(phases(dragged) == [.changed])
        #expect(!dragged.passOriginal)
        #expect(pipeline.take(e(.move, 100, 360, 1.4), from: 0, regions: [phone]) == .pass)
        let up = pipeline.take(e(.leftUp, 100, 360, 1.5), from: 0, regions: [phone])
        #expect(phases(up) == [.ended])
        #expect(!commands(up).contains(.replayCurrent))
        #expect(pipeline.take(e(.move, 100, 400, 1.6), from: 0, regions: [phone]) == .pass)
    }

    @Test("构造延迟：首个合法拖动先认出滑动，每段只认一次，抬起后清状态")
    func delayedPanIsNotLongPress() {
        var touch = RustDeskTouch()
        _ = touch.normalize(e(.leftDown, 0))
        let first = touch.normalize(e(.leftDrag, 100, 400, 0.8))
        #expect(first.before == [TouchInput(.recognized(.slide), at: CGPoint(x: 100, y: 400), time: 0.8)])
        #expect(first.current == TouchInput(.drag, at: CGPoint(x: 100, y: 400), time: 0.8))
        #expect(touch.normalize(e(.leftDrag, 100, 450, 0.9)).before.isEmpty)
        #expect(touch.normalize(e(.leftUp, 100, 450, 1)).current?.kind == .release)
        #expect(touch.normalize(e(.leftDrag, 100, 500, 1.1)) == .ignored)
        #expect(touch.deadline == nil)

        var pipeline = TouchPipeline(normalizers: [RustDeskTouch.self])
        _ = pipeline.take(e(.leftDown, 0), from: 0, regions: [phone])
        let drag = pipeline.take(e(.leftDrag, 100, 400, 0.8), from: 0, regions: [phone])
        #expect(phases(drag) == [.began, .changed])
        #expect(!drag.passOriginal)
        #expect(!commands(drag).contains(.replayPress))
        #expect(!commands(drag).contains(.replayCurrent))
        let up = pipeline.take(e(.leftUp, 100, 400, 0.9), from: 0, regions: [phone])
        #expect(phases(up) == [.ended])
        #expect(!up.passOriginal)
    }

    @Test("构造连续点击：两次都保留按下并在抬起时按顺序回放原事件")
    func tapsReplayOriginals() {
        var pipeline = TouchPipeline(normalizers: [RustDeskTouch.self])
        for start in [0.0, 0.15] {
            let down = pipeline.take(e(.leftDown, start), from: 0, regions: [phone])
            #expect(down == TouchStep(passOriginal: false, actions: [.holdOriginal]))
            let up = pipeline.take(e(.leftUp, start + 0.05), from: 0, regions: [phone])
            #expect(commands(up) == [.replayPress, .replayCurrent])
            #expect(up.actions.last == .dropHeld)
            #expect(!up.passOriginal)
        }
    }

    @Test("屏外起手拖入手机屏仍旁路，不扣按下、不补滚动")
    func outsidePressStaysOutside() {
        var pipeline = TouchPipeline(normalizers: [RustDeskTouch.self])
        for event in [e(.leftDown, 600, 300, 0), e(.move, 100, 300, 0.1), e(.leftDrag, 100, 340, 0.2), e(.leftUp, 100, 340, 0.3)] {
            let step = pipeline.take(event, from: 0, regions: [phone])
            #expect(step.passOriginal)
            #expect(commands(step).isEmpty)
            #expect(!step.actions.contains(.holdOriginal))
        }
    }

    @Test("手机内起手滑出边界仍滚动并成对结束，之后孤立输入旁路")
    func insidePressFinishesOutside() {
        var pipeline = TouchPipeline(normalizers: [RustDeskTouch.self])
        _ = pipeline.take(e(.leftDown, 0), from: 0, regions: [phone])
        let drag = pipeline.take(e(.leftDrag, 600, 300, 0.1), from: 0, regions: [phone])
        #expect(phases(drag) == [.began, .changed])
        #expect(!drag.passOriginal)
        let up = pipeline.take(e(.leftUp, 600, 300, 0.2), from: 0, regions: [])
        #expect(phases(up) == [.ended])
        #expect(!up.passOriginal)
        #expect(up.actions.last == .dropHeld)
        #expect(pipeline.take(e(.leftDrag, 100, 340, 0.3), from: 0, regions: [phone]) == .pass)
    }

    @Test("重连清除按下状态；未按下的移动不被合成滚动")
    func resetAndMoves() {
        var pipeline = TouchPipeline(normalizers: [RustDeskTouch.self])
        _ = pipeline.take(e(.leftDown, 0), from: 0, regions: [phone])
        pipeline.reset()
        for event in [e(.move, 100, 350, 0.1), e(.move, 100, 400, 0.2), e(.leftDrag, 100, 450, 0.3), e(.leftUp, 100, 450, 0.4)] {
            #expect(pipeline.take(event, from: 0, regions: [phone]) == .pass)
        }
        #expect(!pipeline.isCoasting)
        #expect(pipeline.deadline == nil)
    }

    @Test("重复按下归入原序列，跨屏也不泄漏按键或改变起手区域", arguments: [false, true], [false, true])
    func duplicatePress(inside: Bool, alreadySliding: Bool) {
        let x = inside ? 100.0 : 600.0
        var events = [e(.leftDown, x, 300, 0)]
        if alreadySliding { events.append(e(.leftDrag, x, 320, 0.1)) }
        events += [e(.leftDown, inside ? 600 : 100, 900, 0.2), e(.leftUp, x, 320, 0.3)]
        var touch = RustDeskTouch(), grammar = TouchGrammar()
        var pipeline = TouchPipeline(normalizers: [RustDeskTouch.self])
        var presses = 0, releases = 0
        for (i, event) in events.enumerated() {
            let normalized = touch.normalize(event)
            for input in normalized.before { #expect(grammar.check(input, synthesized: true) == nil) }
            if let input = normalized.current {
                #expect(grammar.check(input, synthesized: false) == nil)
                if input.kind == .press { presses += 1 }
                if input.kind == .release { releases += 1 }
            }
            let step = pipeline.take(event, from: 0, regions: [phone])
            #expect(step.passOriginal == !inside)
            if i > 0 {
                #expect(!step.actions.contains(.holdOriginal))
                #expect(!commands(step).contains(.replayPress))
                #expect(!commands(step).contains(.replayCurrent))
            }
            if i == events.count - 2 {
                for command in commands(step) {
                    if case .scroll(let scroll) = command {
                        #expect(scroll.deltaX == 0 && scroll.deltaY == 0)
                    }
                }
            }
        }
        #expect(presses == 1 && releases == 1)
        #expect(touch.normalize(e(.leftUp, 1)) == .ignored)
    }

    @Test("真实505条录制：孤立事件保留并忽略，18段完整输入合语法，10段滑动各识别一次")
    func recordingGrammar() throws {
        let recording = try Recording.load()
        let events = recording.map(\.event)
        #expect(events.count == 505)
        #expect(events.first?.time == 0)
        #expect(events.last?.time == 28.042354)
        #expect(events.first?.location == CGPoint(x: -219, y: 522))
        #expect(events.filter { $0.kind == .leftDown }.count == 18)
        #expect(events.filter { $0.kind == .leftDrag }.count == 420)
        #expect(events.filter { $0.kind == .leftUp }.count == 20)
        #expect(events.filter { $0.kind == .move }.count == 47)
        #expect(recording.contains { $0.clicks == 2 })
        var touch = RustDeskTouch(), grammar = TouchGrammar()
        var presses = 0, drags = 0, releases = 0, slides = 0
        for event in events {
            let normalized = touch.normalize(event)
            for input in normalized.before {
                #expect(grammar.check(input, synthesized: true) == nil)
                if input.kind == .recognized(.slide) { slides += 1 }
            }
            if let input = normalized.current {
                #expect(grammar.check(input, synthesized: false) == nil)
                switch input.kind {
                case .press: presses += 1
                case .drag: drags += 1
                case .release: releases += 1
                default: break
                }
            }
        }
        #expect(presses == 18)
        #expect(drags == 406) // 387 条有效左键拖动 + 19 条按下后的变位置 move
        #expect(releases == 18)
        #expect(slides == 10)
        #expect(touch.normalize(e(.leftUp, 100)) == .ignored)
        #expect(touch.deadline == nil)
    }

    @Test("真实录制与派生故障模型：10段滚动、8次点击；仅按下后的变位置move参与滚动", arguments: [false, true])
    func recordingPipeline(derivedMoves: Bool) throws {
        let recorded = try Recording.load().map(\.event)
        // true 是把真实录制的 Ldrag 替换为 move 的派生故障模型，不是新的实机录制。
        // 原始 fixture 不改动，也不使用已被回放循环污染的失败流重建正常时序。
        let events = derivedMoves ? recorded.map {
            PointerEvent($0.kind == .leftDrag ? .move : $0.kind, at: $0.location, time: $0.time)
        } : recorded
        // 测试区域覆盖原始负坐标；不平移或缩放录制。
        let recordedRegion = TouchRegion(frame: CGRect(x: -540, y: 0, width: 540, height: 1080), scale: 1)
        var pipeline = TouchPipeline(normalizers: [RustDeskTouch.self])
        var began = 0, ended = 0, clicks = 0, selections = 0, rightClicks = 0
        var passedMoves = 0, consumedMoves = 0
        var nextFrame: Double?
        for event in events {
            while let frame = nextFrame, frame <= event.time, pipeline.isCoasting {
                _ = pipeline.momentumFrame()
                nextFrame = frame + 1 / Momentum.frameRate
            }
            let step = pipeline.take(event, from: 0, regions: [recordedRegion])
            if event.kind == .move {
                if step.passOriginal {
                    passedMoves += 1
                    #expect(step == .pass)
                } else {
                    consumedMoves += 1
                }
            }
            let actions = commands(step)
            if actions.contains(.replayCurrent) {
                if event.kind == .leftUp { clicks += 1 } else { selections += 1 }
            }
            for action in actions {
                switch action {
                case .scroll(let scroll) where scroll.phase == .began: began += 1
                case .scroll(let scroll) where scroll.phase == .ended:
                    ended += 1
                    nextFrame = pipeline.isCoasting ? event.time + 1 / Momentum.frameRate : nil
                case .rightClick: rightClicks += 1
                default: break
                }
            }
        }
        // 派生模型中另有 14 条同位置 Ldrag 变成 move，按同位置旁路规则放行。
        #expect(passedMoves == (derivedMoves ? 75 : 28))
        #expect(consumedMoves == (derivedMoves ? 392 : 19))
        #expect(began == 10)
        #expect(ended == 10)
        #expect(clicks == 8)
        #expect(selections == 0)
        #expect(rightClicks == 0)
    }
}
