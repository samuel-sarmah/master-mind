class MasterMind
  def initialize
    @code_length = 4
    @colors = [1, 2, 3, 4, 5, 6]
    @max_attempts = 12
    player_role
  end

  def player_role
    loop do
      puts "Would you like to be a code maker or code breaker? maker/breaker"
      answer = gets.chomp.downcase.strip

      case answer
      when "maker"
        make_code
        break
      when "breaker"
        random_code
        break
      else
        puts "Invalid choice. Please enter 'maker' or 'breaker'."
      end
    end
  rescue StandardError => e
    puts "Error reading input: #{e.message}. Please try again."
    retry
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
    possible_codes = generate_all_possible_codes

    while @attempts < @max_attempts && !possible_codes.empty?
      # Use minimax strategy to choose next guess
      next_guess = select_best_guess(possible_codes)
      puts "Computer guesses: #{next_guess.join}"

      feedback = get_human_feedback(next_guess)
      break if feedback.nil? # Human indicated game should end

      possible_codes = filter_possible_codes(possible_codes, next_guess, feedback)
      @attempts += 1

      if feedback[:correct_position] == @code_length
        puts "Computer cracked the code in #{@attempts} attempts!"
        return
      end
    end

    puts "Computer couldn't crack the code in #{@max_attempts} attempts."
  end

  def generate_all_possible_codes
    @colors.repeated_permutation(@code_length).to_a
  end

  def select_best_guess(possible_codes)
    # For simplicity, just return the first possible code
    # Could implement more sophisticated minimax here
    possible_codes.first
  end

  def get_human_feedback(_guess)
    puts "Enter feedback for this guess:"

    while true
      puts "Black pegs (correct position, 0-#{@code_length}):"
      black_input = gets.chomp

      if black_input.match?(/^\d+$/)
        black = black_input.to_i
        break if black.between?(0, @code_length)
      end

      puts "Invalid input. Please enter a number between 0 and #{@code_length}."
    end

    while true
      puts "White pegs (correct color, wrong position, 0-#{@code_length - black}):"
      white_input = gets.chomp

      if white_input.match?(/^\d+$/)
        white = white_input.to_i
        break if white.between?(0, @code_length - black)

        puts "Total pegs cannot exceed #{@code_length}. Try again."

      else
        puts "Invalid input. Please enter a number between 0 and #{@code_length - black}."
      end
    end

    { correct_position: black, correct_color: white }
  rescue StandardError => e
    puts "Error reading feedback: #{e.message}. Ending game."
    nil
  end

  def filter_possible_codes(possible_codes, guess, feedback)
    possible_codes.select do |code|
      check_code_guess(code, guess) == feedback
    end
  end

  def check_code_guess(secret, guess)
    correct_position = 0
    correct_color = 0
    secret_copy = secret.dup
    guess_copy = guess.dup

    guess.each_with_index do |digit, index|
      next unless digit == secret_copy[index]

      correct_position += 1
      secret_copy[index] = nil
      guess_copy[index] = nil
    end

    guess_copy.compact.each do |digit|
      if index = secret_copy.index(digit)
        correct_color += 1
        secret_copy[index] = nil
      end
    end

    { correct_position: correct_position, correct_color: correct_color }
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
