import SwiftUI

struct TeacherClassSelectView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selection: Set<TeacherClass>

    private let onSave: () -> Void

    init(selection: Set<TeacherClass> = [], onSave: @escaping () -> Void) {
        _selection = State(initialValue: selection)
        self.onSave = onSave
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button(action: { dismiss() }) {
                Image("WordPackDetailBackIcon")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .padding(.leading, -8)
            .padding(.top, 12)
            .accessibilityLabel("뒤로")

            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("한국 선생님, 환영해요!").frame(height: 33.8)
                        Text("담당하는 반을 골라 주세요").frame(height: 33.8)
                    }
                    .font(.system(size: 26, weight: .heavy))
                    .tracking(-0.78)
                    .foregroundStyle(StudentPalette.ink)
                    .lineLimit(1)
                    .padding(.top, 12)
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isHeader)

                    TeacherClassPicker(selection: selection, onToggle: toggle, onSelectAll: toggleAll)

                    TeacherClassSaveButton(count: selection.count, action: onSave)
                }
                .padding(.bottom, 32)
            }
            .scrollIndicators(.hidden)
        }
        .padding(.horizontal, 20)
        .background(Color.white.ignoresSafeArea())
        .preferredColorScheme(.light)
    }

    private func toggleAll() {
        selection = selection.count == TeacherClass.all.count ? [] : Set(TeacherClass.all)
    }

    private func toggle(_ teacherClass: TeacherClass) {
        if selection.contains(teacherClass) {
            selection.remove(teacherClass)
        } else {
            selection.insert(teacherClass)
        }
    }
}

#Preview("반 선택 전 · 932:21833") {
    TeacherClassSelectView { }
}

#Preview("반 선택 · 932:21988") {
    TeacherClassSelectView(selection: Set(TeacherClass.assigned)) { }
}
