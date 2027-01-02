import SwiftUI

@main
struct WordMateApp: App {
    @State private var showsHomeAfterQuizExit = false
    @State private var showsHomeAfterWrongNote = false

    var body: some Scene {
        WindowGroup {
            rootView
        }
    }

    @ViewBuilder
    private var rootView: some View {
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("-show-main-preview") {
            StudentMainView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-teacher-absent-preview") {
            TeacherDashboardView(openedStudent: TeacherStudent.samples[1])
        } else if ProcessInfo.processInfo.arguments.contains("-show-teacher-student-preview") {
            TeacherDashboardView(openedStudent: TeacherStudent.samples[0])
        } else if ProcessInfo.processInfo.arguments.contains("-show-teacher-dashboard-preview") {
            TeacherDashboardView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-teacher-main-preview") {
            TeacherMainView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-teacher-class-selected-preview") {
            TeacherClassSelectView(selection: Set(TeacherClass.assigned)) { }
        } else if ProcessInfo.processInfo.arguments.contains("-show-teacher-class-preview") {
            TeacherClassSelectView { }
        } else if ProcessInfo.processInfo.arguments.contains("-show-marketing-consent-preview") {
            MarketingConsentView { }
        } else if ProcessInfo.processInfo.arguments.contains("-show-signup-consent-all-preview") {
            SignupConsentView(selectsAll: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-signup-consent-none-preview") {
            SignupConsentView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-signup-consent-preview") {
            SignupConsentView(selectsRequired: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-terms-preview") {
            StudentTermsView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-inquiry-history-preview") {
            StudentHelpView(startsInquiry: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-inquiry-send-preview") {
            StudentHelpView(startsInquiry: true, startsWriting: true, draft: .sample)
        } else if ProcessInfo.processInfo.arguments.contains("-show-inquiry-category-preview") {
            StudentHelpView(startsInquiry: true, startsWriting: true, showsCategories: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-inquiry-preview") {
            StudentHelpView(startsInquiry: true, startsWriting: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-faq-preview") {
            StudentHelpView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-announcement-detail-preview") {
            StudentAnnouncementDetailView(announcement: Announcement.samples[0])
        } else if ProcessInfo.processInfo.arguments.contains("-show-announcements-preview") {
            StudentAnnouncementsView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-logout-preview") {
            StudentMyAccountView(showsLogout: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-withdraw-preview") {
            StudentMyAccountView(showsWithdraw: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-other-devices-logout-preview") {
            StudentLoginDevicesView(showsLogoutOthers: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-device-logout-preview") {
            StudentLoginDevicesView(deviceToLogOut: LoginDevice.samples[1])
        } else if ProcessInfo.processInfo.arguments.contains("-show-login-devices-preview") {
            StudentLoginDevicesView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-notification-settings-preview") {
            StudentNotificationSettingsView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-achievements-preview") {
            StudentAchievementsView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-xp-history-preview") {
            StudentXPHistoryView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-blocked-profile-preview") {
            StudentFriendProfileView(isBlocked: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-friend-block-sheet-preview") {
            StudentFriendProfileView(showsBlockSheet: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-friend-profile-preview") {
            StudentFriendProfileView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-friends-blocked-preview") {
            StudentFriendsView(initialTab: 3)
        } else if ProcessInfo.processInfo.arguments.contains("-show-friends-sent-preview") {
            StudentFriendsView(initialTab: 2)
        } else if ProcessInfo.processInfo.arguments.contains("-show-friends-received-preview") {
            StudentFriendsView(initialTab: 1)
        } else if ProcessInfo.processInfo.arguments.contains("-show-friends-preview") {
            StudentFriendsView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-daily-complete-preview") {
            StudentDailyCompleteView(onClose: { }, onHome: { }, onReview: { })
        } else if ProcessInfo.processInfo.arguments.contains("-show-daily-quiz-wrong-preview") {
            StudentDailyQuizView(initialWrongIndex: 0)
        } else if ProcessInfo.processInfo.arguments.contains("-show-daily-quiz-preview") {
            StudentDailyQuizView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-daily-last-word-preview") {
            StudentDailySentenceView(initialWordIndex: 2)
        } else if ProcessInfo.processInfo.arguments.contains("-show-daily-sentence-preview") {
            StudentDailySentenceView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-solved-words-preview") {
            StudentSolvedWordsView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-study-record-preview") {
            StudentStudyRecordView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-rank-badges-preview") {
            StudentRankBadgesView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-my-support-preview") {
            StudentMySupportView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-my-account-preview") {
            StudentMyAccountView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-my-settings-preview") {
            StudentMySettingsView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-my-activity-preview") {
            StudentMyActivityView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-my-study-preview") {
            StudentMyStudyView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-my-page-preview") {
            StudentMyPageView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-ranking-preview") {
            StudentRankingView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-guest-lobby-preview") {
            StudentBattleLobbyView(role: .guest)
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-join-code-preview") {
            StudentBattleJoinCodeView(initialCode: "0903")
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-lobby-preview") {
            StudentBattleLobbyView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-pack-picker-preview") {
            StudentBattleCreateView(initiallyShowsPackPicker: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-settings-preview") {
            StudentBattleCreateView(initiallyShowsSettings: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-create-preview") {
            StudentBattleCreateView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-report-preview") {
            StudentBattleResultView(initiallyReportedRank: 2, initialReportReason: .cheating)
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-wrong-words-preview") {
            StudentBattleWrongWordsView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-result-preview") {
            StudentBattleResultView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-question-wrong-preview") {
            StudentBattleQuestionView(initialWrongIndex: 0)
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-question-preview") {
            StudentBattleQuestionView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-quick-preview") {
            StudentBattleView(initiallyShowsMatching: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-record-preview") {
            StudentBattleRecordView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-battle-preview") {
            StudentBattleView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-wordpack-empty-search-preview") {
            StudentWordPackView(initialSearchText: "없음")
        } else if ProcessInfo.processInfo.arguments.contains("-show-word-add-preview") {
            StudentWordPackAddView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-word-add-example-preview") {
            StudentWordPackAddView(initialText: "영어 / 뜻\n영어1/ 뜻1", initiallyShowsExamples: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-word-edit-preview") {
            StudentWordPackDetailView(initiallyEditsFirstWord: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-wordpack-delete-preview") {
            StudentWordPackDetailView(initiallyShowsDelete: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-wordpack-report-enabled-preview") {
            StudentWordPackDetailView(
                kind: .basic,
                initiallyHidesMeanings: true,
                initiallyShowsReport: true,
                initialReportReason: .other,
                initialReportDetail: "이유"
            )
        } else if ProcessInfo.processInfo.arguments.contains("-show-wordpack-report-preview") {
            StudentWordPackDetailView(kind: .basic, initiallyHidesMeanings: true, initiallyShowsReport: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-hidden-meanings-preview") {
            StudentWordPackDetailView(kind: .basic, initiallyHidesMeanings: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-basic-wordpack-words-preview") {
            StudentWordPackDetailView(kind: .basic)
        } else if ProcessInfo.processInfo.arguments.contains("-show-my-wordpack-words-preview") {
            StudentWordPackDetailView(kind: .mine)
        } else if ProcessInfo.processInfo.arguments.contains("-show-wordpack-preview") {
            StudentWordPackView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-my-wordpack-preview") {
            StudentMyWordPackView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-wrong-note-selection-preview") {
            StudentWrongNoteView(initiallySelectedWordIDs: ["anticipate"])
        } else if ProcessInfo.processInfo.arguments.contains("-show-wrong-note-graduated-preview") {
            StudentWrongNoteView(initiallyShowsGraduated: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-wrong-note-preview") {
            if showsHomeAfterWrongNote {
                StudentMainView()
            } else {
                StudentWrongNoteView(onBack: { showsHomeAfterWrongNote = true })
            }
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-wrong-preview") {
            StudentQuizWrongFeedbackView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-result-preview") {
            StudentQuizResultView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-correct-preview") {
            StudentQuizCorrectFeedbackView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-exit-preview") {
            if showsHomeAfterQuizExit {
                StudentMainView()
            } else {
                StudentMultipleChoiceQuestionView(
                    exitPreview: true,
                    initiallyShowsExitSheet: true,
                    onQuit: { showsHomeAfterQuizExit = true }
                )
            }
        } else if ProcessInfo.processInfo.arguments.contains("-show-quiz-question-preview") {
            StudentMultipleChoiceQuestionView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-notification-preview") {
            StudentMainView(initiallyShowsNotifications: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-flashcard-back-preview") {
            StudentFlashcardView(initiallyFlipped: true)
        } else if ProcessInfo.processInfo.arguments.contains("-show-flashcard-preview") {
            StudentFlashcardView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-typed-answer-wrong-preview") {
            StudentTypedAnswerWrongView(submittedAnswer: "ㅇ", onClose: { })
        } else if ProcessInfo.processInfo.arguments.contains("-show-typed-answer-preview") {
            StudentTypedAnswerView()
        } else if ProcessInfo.processInfo.arguments.contains("-show-learning-options-preview") {
            StudentLearningSetupFlowView(initialPage: .options)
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
