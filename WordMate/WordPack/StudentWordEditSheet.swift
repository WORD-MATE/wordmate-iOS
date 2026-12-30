import SwiftUI

struct StudentWordEditSheet: View {
    @State private var english: String
    @State private var meaning: String

    let onSave: (_ english: String, _ meaning: String) -> Void
    let onCancel: () -> Void

    init(
        english: String,
        meaning: String,
        onSave: @escaping (_ english: String, _ meaning: String) -> Void,
        onCancel: @escaping () -> Void
    ) {
        _english = State(initialValue: english)
        _meaning = State(initialValue: meaning)
        self.onSave = onSave
        self.onCancel = onCancel
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StudentSheetTitle("단어 수정")

            VStack(alignment: .leading, spacing: 16) {
                StudentSheetTextField(label: "영어", text: $english)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)

                StudentSheetTextField(
                    label: "뜻",
                    text: $meaning,
                    fieldHeight: 48,
                    helpText: "여러 뜻은 쉼표(,)로 나눠요. 최대 5개."
                )
            }
            .padding(.top, 16)

            VStack(spacing: 8) {
                Button(action: save) {
                    StudentSheetActionLabel("저장", style: .primary)
                }

                Button(action: onCancel) {
                    StudentSheetActionLabel("취소", style: .secondary)
                }
            }
            .buttonStyle(.plain)
            .padding(.top, 24)
        }
        .studentSheetSurface()
    }

    private func save() {
        let english = english.trimmingCharacters(in: .whitespacesAndNewlines)
        let meaning = meaning.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !english.isEmpty, !meaning.isEmpty else { return }
        onSave(english, meaning)
    }
}

#Preview("단어 수정") {
    StudentWordEditSheet(
        english: "abandon",
        meaning: "버리다, 포기하다",
        onSave: { _, _ in },
        onCancel: { }
    )
}
