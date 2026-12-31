import SwiftUI

struct StudentBattleWrongWordsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var showsWrongNote = false

    private let words = BattleWrongWord.samples

    var body: some View {
        VStack(spacing: 0) {
            StudentTopBar(title: "틀린 단어", onBack: { dismiss() })

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("틀린 단어 \(words.count)개")
                            .font(.system(size: 28, weight: .heavy))
                            .tracking(-0.98)
                            .foregroundStyle(StudentPalette.ink)
                            .frame(height: 42)
                            .accessibilityAddTraits(.isHeader)

                        Text("이번 대결에서 틀린 단어예요")
                            .font(.system(size: 14, weight: .regular))
                            .tracking(-0.15)
                            .foregroundStyle(StudentPalette.description)
                            .frame(height: 21)
                    }

                    VStack(spacing: 0) {
                        Rectangle()
                            .fill(StudentPalette.border)
                            .frame(height: 1)

                        ForEach(words) { word in
                            BattleWrongWordRow(word: word)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)

            StudentBottomCTA(title: "오답노트로 가기") { showsWrongNote = true }
        }
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
        .fullScreenCover(isPresented: $showsWrongNote) {
            StudentWrongNoteView()
        }
    }
}

#Preview("틀린 단어 · 789:20800") {
    StudentBattleWrongWordsView()
}
