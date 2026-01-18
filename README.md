# Master Mind

A Ruby implementation of the classic Master Mind code-breaking game.

## About the Game

Master Mind is a two-player code-breaking game where one player creates a secret code and the other tries to guess it. This implementation supports both single-player modes:

- **Code Breaker**: You try to guess a computer-generated secret code
- **Code Maker**: You create a secret code and the computer tries to break it

## How to Play

### Game Rules
- The secret code consists of 4 digits
- Each digit can be a number from 1 to 6
- You have 12 attempts to guess the code
- After each guess, you receive feedback in the form of black and white pegs

### Feedback System
- **Black Pegs**: Number of digits that are correct and in the correct position
- **White Pegs**: Number of digits that are correct but in the wrong position

### Running the Game

```bash
ruby main.rb
```

### Game Modes

#### Code Breaker Mode
1. Run the game and choose "breaker" when prompted
2. The computer generates a secret code
3. Enter your guesses (4 digits, e.g., 1234)
4. Use the feedback to refine your next guess
5. Win by guessing all digits in the correct position within 12 attempts

#### Code Maker Mode
1. Run the game and choose "maker" when prompted
2. Create your own secret code (4 digits using numbers 1-6)
3. The computer will attempt to guess your code
4. For each computer guess, provide feedback:
   - Enter the number of black pegs (correct position)
   - Enter the number of white pegs (correct color, wrong position)
5. See if the computer can crack your code!

### Example Gameplay

```
Welcome to Master Mind!
======================
Would you like to be a code maker or code breaker? maker/breaker
breaker
I've generated a secret code of 4 digits using numbers 1-6.
You have 12 attempts to guess it.
Enter your guess (4 digits, e.g., 1234):
1234
Black pegs (correct position): 1
White pegs (correct color, wrong position): 1
Attempts remaining: 11
Enter your next guess:
5678
Black pegs (correct position): 0
White pegs (correct color, wrong position): 2
Attempts remaining: 10
Enter your next guess:
...
```

## Files Structure

- `main.rb` - Entry point for the game
- `master_mind.rb` - Core game logic and class implementation

## Features Implemented

- ✅ Random code generation for breaker mode
- ✅ Input validation for guesses and codes
- ✅ Black and white peg feedback system
- ✅ Win/lose condition checking
- ✅ Computer AI for code maker mode
- ✅ Complete game loop with attempt tracking
- ✅ Error handling and user input validation

## Requirements

- Ruby (version 2.0 or higher)

## Contributing

Feel free to contribute to this project by adding new features or improving the existing implementation!