module Common
  RANGE = [1, 2, 3, 4, 5, 6]

  def player_input
    puts "Enter your code four number (1 through): "
    input = gets.chomp
    input_ascii = input.each_byte.to_a
    until input.length == 4 && input_ascii.all? { |e| e >= 49 && e <= 54 }
      puts "Make sure you have entered a valid code...."
      input = gets.chomp
      input_ascii = input.each_byte.to_a
    end
    @player_input_code = input.split('')
  end
end

class Game
  attr_accessor :board

  def initialize
    @board = Board.new
  end

  def play_again
    puts "Enter 'Y' to play again or 'N' to end.."
    answer = gets.chomp
    case answer
    when 'Y', 'y'
      @board = Board.new
      @board.decide_play_method
      play_again
    else
      "Thanks for playing"
    end
  end
end

class Board
  include Common
  attr_accessor :maker_board, :breaker_board, :turn_count

  def initialize
    @maker_board = []
    @breaker_board = []
    @winner = false
    @match = 0
    @partial = 0
    @player_breaker = PlayerBreaker.new
    @player_maker = PlayerMaker.new
    puts "Enter 1 to be the code breaker and 2 to be the code maker.."
    @player_choice = gets.chomp
    @turn_count = 1
  end

  def player_is_breaker
    @breaker_board = @player_breaker.player_input_code
  end

  def player_is_maker
    @maker_board = @player_maker.player_input_code
    @breaker_board = @player_maker.ai_input_code
  end

  def computer_maker
    i = 1
    while i <= 4
      value = Common::RANGE.sample
      @maker_board << value
      i += 1
    end
  end

  def check_winner
    if @maker_board == @breaker_board
      @turn_count = 13
      @winner = true
    end
  end

  def check_match_partial
    @match = 0
    @partial = 0
    @maker_board.each_with_index do |a, i|
      @breaker_board.each_with_index do |b, j|
        if a == b && i == j
          @match += 1
        elsif a == b && i != j
          @partial += 1
        end
      end
    end
    puts "Match: #{@match}"
    puts "Partial: #{@partial}"
  end

  def result
    case @player_choice
    when '1'
      if @winner == true
        puts "Congratulations, you solved it."
      else
        puts "The code was #{@maker_board.join}. Better luck next time.."
      end
    else
      if @winner == true
        puts "The machine figured out your code"
      else
        puts "You beat the machine.."
      end
    end
  end

  def decide_play_method
    case @player_choice
    when '1'
      play_player_breaker
    else
      play_player_maker
    end
  end

  def play_player_breaker
    computer_maker
    until @turn_count >= 13
      puts "Turn: #{@turn_count}"
      @player_breaker.player_input
      player_is_breaker
      check_winner
      check_match_partial
      @turn_count += 1
    end
    result
  end

  def play_player_maker
    @player_maker.player_input
    @player_maker.first_guess
    check_match_partial
    @turn_count += 1
    until @turn_count >= 13
      puts "Turn: #{@turn_count}"
      @player_maker.solve
      player_is_maker
      check_winner
      check_match_partial
      @turn_count += 1
      sleep(0.5)
    end
    result
  end
end

class PlayerBreaker
  include Common
  attr_accessor :player_input_code

  def initialize
    @player_input_code = []
  end
end

class PlayerMaker
  include Common
  attr_accessor :player_input_code, :ai_input_code

  def initialize
    @player_input_code = []
    @ai_input_code = []
  end

  def first_guess
    value = Common::RANGE.sample
    i = 1
    while i <= 4
      @ai_input_code << value
      i += 1
    end
    puts "Computer Generated: #{@ai_input_code}"
  end

  def solve
    new_guess = []
    i = 0
    while i <= 3
      if @player_input_code[i] == @ai_input_code[i]
        new_guess << @player_input_code[i]
      else
        value = Common::RANGE.sample
        new_guess << value
      end
      i += 1
    end
    @ai_input_code = new_guess
    puts "Computer guessed: #{@ai_input_code}"
  end
end

game = Game.new
game.board.decide_play_method
game.play_again
