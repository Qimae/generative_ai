impl RPSPlayer.start {
    # Create a round node and connect it
    new_round = round();
    root ++> new_round;
    visit new_round;
}

impl RPSPlayer.play_round {
    computer_choice = random.choice(here.choices);

    result = {
        "player_choice": self.choice,
        "computer_choice": computer_choice,
        "winner": self.determine_winner(self.choice, computer_choice)
    };

    return result;
}

impl RPSPlayer.determine_winner(player: str, computer: str) {
    if player == computer {
        return "tie";
    } elif (player == "rock" and computer == "scissors") or
          (player == "paper" and computer == "rock") or
          (player == "scissors" and computer == "paper") {
        return "player";
    } else {
        return "computer";
    }
}
