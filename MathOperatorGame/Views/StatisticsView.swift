import SwiftUI

struct StatisticsView: View {
    
    let playerViewModel: PlayerViewModel
    let gameHistoryManager: GameHistoryManager
    
    var body: some View {
        
        List {
            
            Section("Player") {
                
                Text(playerViewModel.player.name)
            }
            
            Section("Progression") {
                
                LabeledContent(
                    "Level",
                    value: "\(playerViewModel.player.level)"
                )
                
                LabeledContent(
                    "Experience",
                    value: "\(playerViewModel.player.experience) / \(playerViewModel.player.experienceRequired)"
                )
                
                ProgressView(
                    value: Double(playerViewModel.player.experience),
                    total: Double(playerViewModel.player.experienceRequired)
                )
            }
            
            Section("Games") {
                
                LabeledContent(
                    "Games Played",
                    value: "\(playerViewModel.player.totalGamesPlayed)"
                )
                
                LabeledContent(
                    "Accuracy",
                    value: "\(playerViewModel.player.accuracyPercentage)%"
                )
                
                LabeledContent(
                    "Best Streak",
                    value: "\(playerViewModel.player.bestStreak)"
                )
            }
            
            Section("Best Scores") {
                
                LabeledContent(
                    "Easy",
                    value: "\(playerViewModel.player.bestScoreEasy)"
                )
                
                LabeledContent(
                    "Medium",
                    value: "\(playerViewModel.player.bestScoreMedium)"
                )
            }
            
            Section("History") {
                
                NavigationLink(
                    destination: GameHistoryView(
                        gameHistoryManager: gameHistoryManager
                    )
                ) {
                    
                    Label(
                        "Game History",
                        systemImage: "clock.arrow.circlepath"
                    )
                }
            }
            
            Section("Achievements") {
                
                ForEach(
                    AchievementManager.achievements(
                        for: playerViewModel.player
                    )
                ) { achievement in
                    
                    AchievementRow(
                        achievement: achievement
                    )
                }
            }
        }
        .navigationTitle("Statistics")
    }
}

#Preview {
    NavigationStack {
        StatisticsView(
            playerViewModel: PlayerViewModel(),
            gameHistoryManager: GameHistoryManager()
        )
    }
}
