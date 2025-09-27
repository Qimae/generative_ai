"""A Rock Paper Scissors Game"""

import random;

obj Game {
    has rounds: int = 3;

    def play {
        raise NotImplementedError("Subclasses must implement this method.");
    }
}

obj RockPaperScissorsGame(Game) {
    has player_score: int = 0, computer_score: int = 0;
    has choices: list = ["rock", "paper", "scissors"];

    def play {
        print(f"Welcome to Rock Paper Scissors! Best of {self.rounds} rounds.");
        
        for round_num in range(1, self.rounds + 1) {
            print(f"\n--- Round {round_num} ---");
            player_choice = input("Enter your choice (rock/paper/scissors): ").lower();
            
            if player_choice not in self.choices {
                print("Invalid choice! Try again.");
                continue;
            }
                
            computer_choice = random.choice(self.choices);
            result = self.determine_winner(player_choice, computer_choice);
            
            print(f"You chose: {player_choice}");
            print(f"Computer chose: {computer_choice}");
            print(f"Result: {result}");
        }
        
        self.show_final_score();
    }

    def determine_winner(player: str, computer: str) {
        if player == computer {
            return "It's a tie!";
        } elif (player == "rock" and computer == "scissors") or 
             (player == "paper" and computer == "rock") or 
             (player == "scissors" and computer == "paper") {
            self.player_score += 1;
            return "You win this round!";
        } else {
            self.computer_score += 1;
            return "Computer wins this round!";
        }
    }
    
    def show_final_score {
        print(f"\n=== Final Score ===");
        print(f"You: {self.player_score}");
        print(f"Computer: {self.computer_score}");
        
        if self.player_score > self.computer_score {
            print("Congratulations! You won the game!");
        } elif self.computer_score > self.player_score {
            print("Computer wins the game! Better luck next time!");
        } else {
            print("It's a tie game!");
        }
    }
}

with entry {
    game = RockPaperScissorsGame();
    game.play();
}