import SwiftUI

struct StudentQuizSpeakerIcon: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Image("QuizQuestionSpeakerBody")
                .resizable()
                .frame(width: 12.033, height: 15.83)
                .offset(x: 0.65, y: 2.08)
            Image("QuizQuestionSpeakerWave")
                .resizable()
                .frame(width: 5.383, height: 10.833)
                .offset(x: 14.2, y: 4.6)
        }
        .frame(width: 20, height: 20, alignment: .topLeading)
    }
}
