// 触摸模式屏上的「适配远控」页：屏幕设置里点「适配远控」进来（见 TouchScreenPage），左上角回到屏幕设置；改的是这一块屏的适配远控。
// 列出登记的远控，现在适配的那家打勾；选另一家回到首页，这块屏当场换成按它的画面区域算的比例（整屏写明「正在调整屏幕」）。
// 和设置里这块屏的详情是同一份配置
import SnugCore
import SwiftUI

struct TouchFitRemotePage: View {
    let screen: ScreenID
    let state: AppState
    let pages: TouchPages
    let intents: any TouchIntents

    var body: some View {
        VStack(spacing: 0) {
            NavBar(title: "适配远控", leading: { BarButton(title: "屏幕设置", back: true) { pages.open(.screen) } })
            ScrollView {
                if let config = state.screen(screen) {
                    VStack(alignment: .leading, spacing: TouchTokens.Space.s) {
                        list(current: ScreenPlan.fitRemote(of: config, registered: state.remotes))
                        Footnote("比例贴合所选远控的画面区域，用它连接时画面铺满、不留黑边")
                    }
                    .readableColumn()
                }
            }
            .scrollIndicators(.never)
        }
    }

    private func list(current: RemoteIdentity?) -> some View {
        ListCard(state.remotes, dividerInset: TouchTokens.Space.margin) { remote in
            Button { choose(remote, current: current) } label: {
                HStack(spacing: TouchTokens.Space.m) {
                    Text(remote.displayName).font(TouchTokens.Font.body.font)
                    Spacer(minLength: TouchTokens.Space.s)
                    if remote == current {
                        Image(systemName: "checkmark").font(TouchTokens.Font.body.font.weight(.semibold)).foregroundStyle(TouchTokens.Color.tint)
                    }
                }
                .padding(.horizontal, TouchTokens.Space.margin)
                .frame(minHeight: TouchTokens.Size.touchTarget)
                .contentShape(Rectangle())
            }
            .buttonStyle(PressableStyle())
            .accessibilityAddTraits(remote == current ? .isSelected : [])
        }
    }

    /// 选中的那家不用再选；选另一家回到首页，整屏写明「正在调整屏幕」
    private func choose(_ remote: RemoteIdentity, current: RemoteIdentity?) {
        guard remote != current else { return }
        pages.close()
        intents.setFitRemote(remote)
    }
}
