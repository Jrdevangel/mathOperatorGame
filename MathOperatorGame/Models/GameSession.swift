import Foundation

struct GameSession: Codable {
    
    let difficulty: Difficulty
    static let maxQuestions = 10
    
    private(set) var score = 0
    private(set) var questionsAnswered = 0
    private(set) var attempts = 0
    private(set) var correctAnswers = 0
    private(set) var currentStreak = 0
    private(set) var bestStreak = 0
    
    mutating func registerCorrectAnswer() {
        
        attempts += 1
        
        score += 1
        questionsAnswered += 1
        correctAnswers += 1
        
        currentStreak += 1
        
        if currentStreak > bestStreak {
            bestStreak = currentStreak
        }
    }
    
    mutating func registerIncorrectAnswer() {
        
        attempts += 1
        currentStreak = 0
        questionsAnswered += 1
    }
    
    var accuracy: Double {
        
        guard attempts > 0 else {
            return 0
        }
        
        return Double(correctAnswers) / Double(attempts)
    }
    
        var currentQuestionNumber: Int {
            questionsAnswered + 1
            
        }
        
        var isFinished: Bool {
            questionsAnswered >= Self.maxQuestions
        }
    }
