require_relative "lib/welcome_msg"

class Game
  @@turn_count = 1
  @@winner = ""

  def initialize
    print "Player-1 Enter your name: "
    @player_one = gets.chomp
    print "\nPlayer-2 Enter your name: "
    @player_two = gets.chomp
    @board = Array.new(3) { Array.new(3, "_") }
  end

  def display_board(board)
    puts "\r"
    puts "\t#{board[0][0]} | #{board[0][1]} | #{board[0][2]}"
    puts "\t#{board[1][0]} | #{board[1][1]} | #{board[1][2]}"
    puts "\t#{board[2][0]} | #{board[2][1]} | #{board[2][2]}"
    puts "\r"
  end

  def player_turn(turn)
    if turn.odd?
      player_choice(@player_one, "X")
    else
      player_choice(@player_two, "O")
    end
  end

  def player_choice(player, symbol)
    puts "#{player} please enter where you need to place #{symbol}.(eg: 0 1)"
    input = gets.chomp
    input_array = input.split
    coord_one = input_array[0].to_i
    coord_two = input_array[1].to_i

    until input.match(/\s/) && coord_one.between?(0, 2) && coord_two.between?(0, 2) && @board[coord_one][coord_two] == "_"
      puts "Please enter valid input for empty space"

      input = gets.chomp
      input_array = input.split
      coord_one = input_array[0].to_i
      coord_two = input_array[1].to_i
    end
    add_to_board(coord_one, coord_two, symbol)
  end

  def add_to_board(coord_one, coord_two, symbol)
    @board[coord_one][coord_two] = symbol
    @@turn_count += 1
  end

  def three_across
    @board.each do |i|
      if i.all? { |j| j == "X" }
        @@winner = "X"
        @@turn_count = 10
      elsif i.all? { |j| j == "O" }
        @@winner = "O"
        @@turn_count = 10
      else
        nil
      end
    end
  end

  def three_down
    flat = @board.flatten
    flat.each_with_index do |v, i|
      if v == 'X' && flat[i+3] == 'X' && flat[i+6] == 'X'
        @@winner = 'X'
        @@turn_count = 10
      elsif v == 'O' && flat[i+3] == 'O' && flat[i+6] == 'O'
        @@winner = 'O'
        @@turn_count = 10
      else
        nil
      end
    end
  end
  def three_diagonal
    center_value = @board[1][1]
    if center_value == 'X' || center_value == 'O'
      if @board[0][0] == center_value && @board[2][2] == center_value
        @@winner = center_value
        @@turn_count = 10
      elsif @board[0][2] == center_value && @board[2][0] == center_value
        @@winner = center_value
        @@turn_count = 10
      end
    end
  end
  
  def declare_winner(symbol)
    case symbol
    when 'X'
      puts "#{@player_one} wins the game"
    when 'O'
      puts "#{@player_two} wins tha game"
    else
      puts 'Match tie...'
    end
  end

  def start_game
    puts "\n"
    display_board(@board)

    until @@turn_count >= 10
      player_turn(@@turn_count)
      three_across
      three_diagonal
      three_down
      display_board(@board)
    end

    declare_winner(@@winner)
  end
end

message
game = Game.new
game.start_game
