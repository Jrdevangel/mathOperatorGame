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
        }

        let operationType = availableOperations.randomElement()!

        switch operationType {

        case .subtraction:

            if difficulty == .medium {

                let minimumFirstNumber = max(5, maxNumber / 2)

                let firstNumber = Int.random(
                    in: minimumFirstNumber...maxNumber
                )

                let secondNumber = Int.random(
                    in: 2...(firstNumber - 2)
                )

                return MathOperation(
                    firstNumber: firstNumber,
                    secondNumber: secondNumber,
                    operationType: .subtraction
                )
            }

            let firstNumber = Int.random(
                in: 1...maxNumber
            )

            let secondNumber = Int.random(
                in: 1...firstNumber
            )

            return MathOperation(
                firstNumber: firstNumber,
                secondNumber: secondNumber,
                operationType: .subtraction
            )

        case .multiplication:

            let multiplicationMaxNumber: Int

            if difficulty == .medium {

                switch progression {

                case 0:
                    multiplicationMaxNumber = 10

                case 1:
                    multiplicationMaxNumber = 10

                case 2:
                    multiplicationMaxNumber = 12

                case 3:
                    multiplicationMaxNumber = 15

                default:
                    multiplicationMaxNumber = 20
                }

            } else {

                multiplicationMaxNumber = maxNumber
            }

            let firstNumber = Int.random(
                in: 1...multiplicationMaxNumber
            )

            let secondNumber = Int.random(
                in: 1...multiplicationMaxNumber
            )

            return MathOperation(
                firstNumber: firstNumber,
                secondNumber: secondNumber,
                operationType: .multiplication
            )

        case .division:

            let divisor = Int.random(
                in: 1...10
            )

            let quotient = Int.random(
                in: 1...maxNumber
            )

            return MathOperation(
                firstNumber: divisor * quotient,
                secondNumber: divisor,
                operationType: .division
            )

        case .addition:

            if difficulty == .medium {

                let minimumNumber = max(
                    3,
                    maxNumber / 3
                )

                return MathOperation(
                    firstNumber: Int.random(
                        in: minimumNumber...maxNumber
                    ),
                    secondNumber: Int.random(
                        in: minimumNumber...maxNumber
                    ),
                    operationType: .addition
                )
            }

            return MathOperation(
                firstNumber: Int.random(
                    in: 1...maxNumber
                ),
                secondNumber: Int.random(
                    in: 1...maxNumber
                ),
                operationType: .addition
            )
        }
    }
}
