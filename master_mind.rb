class MasterMind
  def initialize
    @code_length = 4
    @colors = [1, 2, 3, 4, 5, 6]
    @max_attempts = 12
    player_role
  end

  def player_role
    puts "Would you like to be a code maker or code breaker? maker/breaker"
    answer = gets.chomp.downcase
    if answer == "maker"
      make_code
    elsif answer == "breaker"
      random_code
    else
      puts "Invalid choice. Please enter 'maker' or 'breaker'."
      player_role
    end
  end

  def random_code
    @secret_code = Array.new(@code_length) { @colors.sample }
    @attempts = 0
    puts "I've generated a secret code of #{@code_length} digits using numbers 1-6."
    puts "You have #{@max_attempts} attempts to guess it."
    puts "Enter your guess (#{@code_length} digits, e.g., 1234):"
    take_guess
  end

  def make_code
    puts "Enter your secret code (#{@code_length} digits using numbers 1-6):"
    while true
      input = gets.chomp
      if valid_code?(input)
        @secret_code = input.chars.map(&:to_i)
        break
      else
        puts "Invalid code. Please enter #{@code_length} digits using numbers 1-6:"
      end
    end
    @attempts = 0
    puts "Code set! Now I'll try to break it."
    computer_guess
  end

  def valid_code?(input)
    return false if input.length != @code_length

    input.chars.all? { |char| char.to_i.between?(1, 6) && char.match?(/\d/) }
  end

  def take_guess
    while @attempts < @max_attempts
      guess = gets.chomp
      if valid_code?(guess)
        guess_array = guess.chars.map(&:to_i)
        feedback = check_guess(guess_array)
        display_feedback(feedback)

        if feedback[:correct_position] == @code_length
          puts "Congratulations! You've cracked the code in #{@attempts + 1} attempts!"
          return
        end

        @attempts += 1
        puts "Attempts remaining: #{@max_attempts - @attempts}"
        puts "Enter your next guess:" if @attempts < @max_attempts
      else
        puts "Invalid guess. Please enter #{@code_length} digits using numbers 1-6:"
      end
    end

    puts "Game over! The secret code was: #{@secret_code.join}"
  end

  def computer_guess
    # Simple computer guessing strategy - to be implemented
    puts "Computer guessing mode not yet implemented."
  end

  def check_guess(guess)
    correct_position = 0
    correct_color = 0
    secret_copy = @secret_code.dup
    guess_copy = guess.dup

    # Check for correct positions
    guess.each_with_index do |digit, index|
      next unless digit == secret_copy[index]

      correct_position += 1
      secret_copy[index] = nil
      guess_copy[index] = nil
    end

    # Check for correct colors in wrong positions
    guess_copy.compact.each do |digit|
      if index = secret_copy.index(digit)
        correct_color += 1
        secret_copy[index] = nil
      end
    end

    { correct_position: correct_position, correct_color: correct_color }
  end

  def display_feedback(feedback)
    black_pegs = feedback[:correct_position]
    white_pegs = feedback[:correct_color]

    puts "Black pegs (correct position): #{black_pegs}"
    puts "White pegs (correct color, wrong position): #{white_pegs}"
  end
end
