import SwiftUI

@main
struct WordMateApp: App {
    var body: some Scene {
        WindowGroup {
            rootView
        }
    }

    @ViewBuilder
    private var rootView: some View {
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("-show-my-wordpack-preview") {
            StudentMyWordPackView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-wrong-preview") {
            StudentQuizWrongFeedbackView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-correct-preview") {
            StudentQuizCorrectFeedbackView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-exit-preview") {
            StudentMultipleChoiceQuestionView(exitPreview: true, initiallyShowsExitSheet: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-question-preview") {
            StudentMultipleChoiceQuestionView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-learning-setup-preview") {
            StudentLearningSetupFlowView()
        } else {
            loginView
        }
        #else
        loginView
        #endif
    }

    private var loginView: some View {
        NavigationStack {
            StudentLoginView()
        }
        .tint(Color(red: 182 / 255, green: 227 / 255, blue: 35 / 255))
    }
}
