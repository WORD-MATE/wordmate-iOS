import SwiftUI

struct StudentBattleLobbyView: View {
    enum Role {
        case host
        case guest
    }

    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?

    private let role: Role
    private let room: BattleRoom

    init(role: Role = .host) {
        self.role = role
        room = role == .host ? .hosting : .joined
    }

    var body: some View {
        VStack(spacing: 0) {
            StudentPlainHeader(title: "대기실", closeLabel: "나가기", onClose: { dismiss() })

            ScrollView {
                VStack(spacing: 32) {
                    BattleInvitePanel(
                        room: room,
                        onCopy: { notice = "코드 복사" },
                        onShare: { notice = "링크 공유" }
                    )

                    BattleParticipantSection(
                        room: room,
                        guide: role == .host ? "참가자의 ✕를 눌러 내보낼 수 있어요" : "방장이 시작하면 바로 시작돼요",
                        onKick: role == .host ? { notice = "\($0.name) 내보내기" } : nil
                    )
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 108)
            }
            .scrollIndicators(.hidden)
            .overlay(alignment: .bottom) { bottomArea }
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .studentNotice($notice)
    }

    private var bottomArea: some View {
        Group {
            switch role {
            case .host: startButton.padding(.top, 4)
            case .guest: BattleWaitingBanner().padding(.top, 16)
            }
        }
        .padding(.bottom, 20)
        .padding(.horizontal, 20)
        .background {
            LinearGradient(
                stops: [.init(color: .white.opacity(0), location: 0), .init(color: .white, location: 0.3)],
                startPoint: .top,
                endPoint: .bottom
            )
        }
    }

    private var startButton: some View {
        Button {
            notice = "대결 시작"
        } label: {
            Text("\(room.participants.count)명으로 시작하기")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(StudentPalette.accentInk)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(StudentPalette.lime, in: RoundedRectangle(cornerRadius: 6))
                .contentShape(RoundedRectangle(cornerRadius: 6))
        }
        .buttonStyle(.plain)
    }
}

#Preview("대기실 · 789:20521") {
    StudentBattleLobbyView()
}
