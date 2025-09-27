
import random;

walker RPSPlayer {
    has choice: str;
    has player_score: int = 0, computer_score: int = 0;

    can start_game with `root entry;
    can play_round with round entry;
    def show_results;
}

node round {
    has round_number: int;
    has choices: list = ["rock", "paper", "scissors"];
    
}

with entry {
    # Create a chain of 3 rounds
    root ++> round(round_number=1) ++> round(round_number=2) ++> round(round_number=3);
    
    RPSPlayer(choice="rock") spawn root;
}