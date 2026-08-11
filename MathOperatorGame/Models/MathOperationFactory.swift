struct MathOperationFactory {

    static func generate(
        difficulty: Difficulty,
        progression: Int = 0
    ) -> MathOperation {

        let maxNumber: Int

        switch progression {
        
        case 0:
            maxNumber = 10
            
        case 1:
            maxNumber = 20
            
        case 2:
            maxNumber = 30

        case 3:
            maxNumber = 50
        
        default:
            maxNumber = 100
        }
        
        let availableOperations: [OperationType]
        
        switch difficulty {
            
        case .easy:
            availableOperations = [
                .addition,
                .subtraction
            ]
            
        case .medium:
            availableOperations = [
                .addition,
                .subtraction,
                .multiplication
            ]
           
        case .advanced:
            availableOperations = OperationType.allCases
        }
        
        let operationType = availableOperations.randomElement()!

        switch operationType {

        case .subtraction:
            
            let firstNumber = Int.random(in: 1...maxNumber)
            let secondNumber = Int.random(in: 1...firstNumber)
            
            return MathOperation(
                firstNumber: firstNumber,
                secondNumber: secondNumber,
                operationType: .subtraction
            )

        case .multiplication:

            let firstNumber = Int.random(in: 1...maxNumber)
            let secondNumber = Int.random(in: 1...maxNumber)

            return MathOperation(
                firstNumber: firstNumber,
                secondNumber: secondNumber,
                operationType: .multiplication
            )

        case .division:
            
            let divisor = Int.random(in: 1...10)
            let quotient = Int.random(in: 1...maxNumber)
            
            return MathOperation(
                firstNumber: divisor * quotient,
                secondNumber: divisor,
                operationType: .division
            )
            
        default:

            return MathOperation(
                firstNumber: Int.random(in: 1...maxNumber),
                secondNumber: Int.random(in: 1...maxNumber),
                operationType: operationType
            )
        }
    }
}
