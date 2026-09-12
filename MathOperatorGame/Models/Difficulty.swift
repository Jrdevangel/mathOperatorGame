enum Difficulty: String, CaseIterable, Codable {

    case easy
    case medium

    var title: String {

        switch self {

        case .easy:
            return "Easy"

        case .medium:
            return "Medium"
        }
    }

    var initialScore: Int {

        switch self {

        case .easy:
            return 0

        case .medium:
            return 5
        }
    }
}
