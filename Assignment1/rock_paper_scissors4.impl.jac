impl RPSPlayer.start_game {
    print("Welcome to Rock Paper Scissors! Best of 3 rounds.");
    visit [-->];
}

impl RPSPlayer.play_round {
    computer_choice = random.choice(here.choices);
    print(f"\n--- Round {here.round_number} ---");
    print(f"You chose: {self.choice}");
    print(f"Computer chose: {computer_choice}");
    
    if self.choice == computer_choice {
        print("It's a tie!");
    } elif self.choice == "rock" and computer_choice == "scissors" or
         self.choice == "paper" and computer_choice == "rock" or
         self.choice == "scissors" and computer_choice == "paper" {
        self.player_score += 1;
        print("You win this round!");
    } else {
        self.computer_score += 1;
        print("Computer wins this round!");
    }
    
    # Continue to next round or end game
    if [-->] {
        visit [-->];
    } else {
        self.show_results();
        disengage;
    }
}

impl RPSPlayer.show_results {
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
