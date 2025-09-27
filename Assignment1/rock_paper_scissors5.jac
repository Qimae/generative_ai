
import random;

walker RPSPlayer {
    has choice: str;

    can start with `root entry;
    can play_round with round entry;
    def determine_winner(player: str, computer: str);
}


node round {
    has choices: list = ["rock", "paper", "scissors"];
}

node winner {
    has result: str;
}


# Will run when in CLI mode (not in cloud)
 with entry:__main__ {
    root spawn RPSPlayer(choice="rock");
    root spawn RPSPlayer(choice="paper");
    root spawn RPSPlayer(choice="scissors");
}
