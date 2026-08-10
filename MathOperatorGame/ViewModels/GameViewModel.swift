import Observation

@Observable
class GameViewModel {
    
    let difficulty: Difficulty
    let playerManager: PlayerManager
    let gameHistoryManager: GameHistoryManager
    
    var session: GameSession
    var operation: MathOperation
    
    var state: GameState = .playing
    var answer = ""
    var feedback = ""
    var isCorrect = false
    
    init(
        difficulty: Difficulty,
        playerManager: PlayerManager,
        gameHistoryManager: GameHistoryManager
    ) {
        
        self.difficulty = difficulty
        self.playerManager = playerManager
        self.gameHistoryManager = gameHistoryManager
        
        self.session = GameSession(
            difficulty: difficulty
        )
        
        self.operation = MathOperationFactory.generate(
            difficulty: difficulty,
            progression: 0
        )
    }
    
    func checkAnswer() {
        
        guard let userAnswer = Int(answer) else {
            feedback = "Please enter a valid number."
            isCorrect = false
            return
        }
        
        if userAnswer == operation.calculateAnswer() {
            
            feedback = "✅ Correct!"
            isCorrect = true
            
            session.registerCorrectAnswer()
            
            if session.isFinished {
                
                playerManager.register(
                    session: session
                )
                
                gameHistoryManager.register(
                    session: session
                )
                
                state = .finished
                
            } else {
                
                generateNextOperation()
            }
            
            answer = ""
            
        } else {
            
            feedback = "❌ Incorrect. Try again!"
            isCorrect = false
            
            session.registerIncorrectAnswer()
            
            if session.isFinished {
                
                playerManager.register(
                    session: session
                )
                
                gameHistoryManager.register(
                    session: session
                )
                
                state = .finished
                
            } else {
                
                generateNextOperation()
            }
        }
    }
    
    private func generateNextOperation() {
        
        operation = MathOperationFactory.generate(
            difficulty: difficulty,
            progression: session.score / 3
        )
    }
    
    func restartGame() {
        
        session = GameSession(
            difficulty: difficulty
        )
        
        operation = MathOperationFactory.generate(
            difficulty: difficulty,
            progression: 0
        )
        
        state = .playing
        
        answer = ""
        feedback = ""
        isCorrect = false
    }
    
    var symbol: String {
        
        switch operation.operationType {
            
        case .addition:
            return "+"
            
        case .subtraction:
            return "-"
            
        case .multiplication:
            return "×"
            
        case .division:
            return "÷"
        }
    }
}
