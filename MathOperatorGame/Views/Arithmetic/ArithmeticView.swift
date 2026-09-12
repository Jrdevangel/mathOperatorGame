import SwiftUI

struct ArithmeticView: View {
    
    let playerViewModel: PlayerViewModel
    let gameHistoryManager: GameHistoryManager
    
    var body: some View {

        VStack(spacing: 25) {

            Text("Arithmetic")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Choose a difficulty level")
                .font(.headline)
                .foregroundStyle(.secondary)

            Spacer()

            NavigationLink(
                destination: GameView(
                    difficulty: .easy,
                    playerViewModel: playerViewModel,
                    gameHistoryManager: gameHistoryManager
                )
            ) {
                Text("Easy")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)

            NavigationLink(
                destination: GameView(
                    difficulty: .medium,
                    playerViewModel: playerViewModel,
                    gameHistoryManager: gameHistoryManager
                )
            ) {
                Text("Medium")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)

            Spacer()
        }
        .padding()
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ArithmeticView(
            playerViewModel: PlayerViewModel(),
            gameHistoryManager: GameHistoryManager()
        )
    }
}
