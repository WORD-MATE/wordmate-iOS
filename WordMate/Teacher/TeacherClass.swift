struct TeacherClass: Hashable, Identifiable {
    let grade: Int
    let number: Int

    var id: Self { self }
    var name: String { "\(grade)학년 \(number)반" }

    static let assigned = [TeacherClass(grade: 1, number: 3), TeacherClass(grade: 2, number: 2)]

    static let all = (1...3).flatMap { grade in
        (1...4).map { TeacherClass(grade: grade, number: $0) }
    }
}
