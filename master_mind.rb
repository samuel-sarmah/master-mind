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
end
