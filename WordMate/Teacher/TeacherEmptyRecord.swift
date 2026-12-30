import SwiftUI

struct TeacherEmptyRecord: View {
    var body: some View {
        Text("이번 주 학습 기록이 없어요.")
            .font(.system(size: 14, weight: .regular))
            .tracking(-0.15)
            .foregroundStyle(StudentPalette.description)
            .frame(height: 21)
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(StudentPalette.control, in: RoundedRectangle(cornerRadius: 6))
    }
}

#Preview("학습 기록 없음") {
    TeacherEmptyRecord()
        .padding(20)
}
