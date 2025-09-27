"""A Rock Paper Scissors Game"""

import random;

obj Game {
    has rounds: int = 3;
    def play;
}

obj RockPaperScissorsGame(Game) {
    has player_score: int = 0, computer_score: int = 0;
    has choices: list = ["rock", "paper", "scissors"];

    def init;
    override def play;
    def determine_winner(player: str, computer: str);
    def show_final_score;
}

with entry {
    game = RockPaperScissorsGame();
    game.play();
}