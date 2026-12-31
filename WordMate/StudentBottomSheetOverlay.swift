import SwiftUI

extension View {
    func studentBottomSheetOverlay<Sheet: View>(
        isPresented: Bool,
        @ViewBuilder sheet: @escaping () -> Sheet
    ) -> some View {
        accessibilityHidden(isPresented)
            .overlay {
                if isPresented {
                    ZStack(alignment: .bottom) {
                        Color(red: 10 / 255, green: 12 / 255, blue: 14 / 255)
                            .opacity(0.45)
                            .ignoresSafeArea()
                            .accessibilityHidden(true)

                        sheet()
                    }
                    .ignoresSafeArea(.container, edges: .bottom)
                    .transition(.opacity)
                }
            }
            .animation(.easeInOut(duration: 0.2), value: isPresented)
    }
}
