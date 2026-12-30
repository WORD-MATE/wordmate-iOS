import SwiftUI

extension View {
    func studentLearningExitOverlay(
        isPresented: Binding<Bool>,
        savedQuestionCount: Int,
        onQuit: @escaping () -> Void
    ) -> some View {
        accessibilityHidden(isPresented.wrappedValue)
            .overlay {
                if isPresented.wrappedValue {
                    ZStack(alignment: .bottom) {
                        Color.black.opacity(0.45)
                            .ignoresSafeArea()
                            .accessibilityHidden(true)

                        StudentLearningExitSheet(
                            onContinue: { isPresented.wrappedValue = false },
                            onQuit: onQuit,
                            savedQuestionCount: savedQuestionCount
                        )
                    }
                    .ignoresSafeArea(edges: .bottom)
                    .transition(.opacity)
                }
            }
            .animation(.easeInOut(duration: 0.2), value: isPresented.wrappedValue)
    }
}
