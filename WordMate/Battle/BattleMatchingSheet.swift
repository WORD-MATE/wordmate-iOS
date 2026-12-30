import SwiftUI

struct BattleMatchingSheet: View {
    var elapsedSeconds = 1
    let onCancel: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StudentSheetTitle("상대를 찾고 있어요")
            waitingStatus
            cancelButton
        }
        .studentSheetSurface()
    }

    private var waitingStatus: some View {
        VStack(spacing: 8) {
            elapsedTime

            Text("60초 안에 상대가 없으면 자동으로 취소돼요")
                .font(.system(size: 13, weight: .regular))
                .tracking(-0.15)
                .foregroundStyle(StudentPalette.muted)
                .lineLimit(1)
                .frame(height: 19.5)
        }
        .padding(.top, 26)
        .frame(maxWidth: .infinity)
    }

    private var elapsedTime: some View {
        Text("\(elapsedSeconds)")
            .font(.system(size: 26, weight: .heavy))
            .tracking(-0.15)
            .monospacedDigit()
            .foregroundStyle(StudentPalette.ink)
            .frame(width: 96, height: 96)
            .padding(.bottom, 12)
            .accessibilityLabel("\(elapsedSeconds)초째 찾는 중")
    }

    private var cancelButton: some View {
        Button(action: onCancel) {
            StudentSheetActionLabel("매칭 취소", style: .secondary)
        }
        .buttonStyle(.plain)
        .padding(.top, 24)
    }
}

#Preview("빠른 대결 · 789:20733") {
    BattleMatchingSheet(onCancel: { })
}
