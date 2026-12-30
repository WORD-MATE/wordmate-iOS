import SwiftUI

extension View {
    func studentNotice(_ title: Binding<String?>) -> some View {
        alert(
            title.wrappedValue ?? "",
            isPresented: Binding(
                get: { title.wrappedValue != nil },
                set: { if !$0 { title.wrappedValue = nil } }
            )
        ) {
            Button("확인", role: .cancel) { }
        } message: {
            Text("이 기능은 아직 연결되지 않았어요.")
        }
    }
}
