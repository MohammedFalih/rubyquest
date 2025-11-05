require 'yaml'
require 'psych'

module Serialize
  def load_game
    if File.exist?('./saved_games')
      puts "Saved files: #{Dir.children('./saved_games').join(" ")}"
      puts "Enter one of the filenames 'filenames.yml'"
      filename = gets.chomp
      from_yaml(filename)
    else 
        puts "There are no files to load. You have to play a new game.."
        load_or_new
    end
  end

  def to_yaml(filename)
    Dir.mkdir('saved_games') unless File.exist?('saved_games')
    f = File.open("saved_games/#{filename}.yml", 'w')
    YAML.dump({
        :word => @word,
        :display => @display,
        :life => @life,
        :player_misses => @player.misses,
        :player_guess_history => @player.guess_history
    }, f)
    f.close
    puts "\nGame saved.."
  end

  def from_yaml(filename)
    file_path = "./saved_games/#{filename}"
    data = Psych.safe_load(File.read(file_path), permitted_classes: [SecretWord,Symbol ,Player, Game])
    
    @word = data[:word]
    @display = data[:display]
    @life = data[:life]
    @player.misses = data[:player_misses]
    @player.guess_history = data[:player_guess_history]
  end
end
