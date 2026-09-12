import Observation

@Observable
class GameViewModel {
    
    let difficulty: Difficulty
    let playerViewModel: PlayerViewModel
    let gameHistoryManager: GameHistoryManager
    
    var session: GameSession
    var operation: MathOperation
    
    var state: GameState = .playing
    var answer = ""
    var feedback = ""
    var isCorrect = false
    
    init(
        difficulty: Difficulty,
        playerViewModel: PlayerViewModel,
        gameHistoryManager: GameHistoryManager
    ) {
        
        self.difficulty = difficulty
        self.playerViewModel = playerViewModel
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
            
        } else {
            
            feedback = "❌ Incorrect."
            isCorrect = false
            
            session.registerIncorrectAnswer()
        }
        
        answer = ""
        
        if session.isFinished {
            
            playerViewModel.register(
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
