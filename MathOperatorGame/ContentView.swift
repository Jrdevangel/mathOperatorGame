import SwiftUI

struct ContentView: View {

    @State
    private var playerViewModel = PlayerViewModel()

    @State
    private var gameHistoryManager = GameHistoryManager()

    var body: some View {

        WelcomeView(
            playerViewModel: playerViewModel,
            gameHistoryManager: gameHistoryManager
        )
    }
}

#Preview {
    ContentView()
}
