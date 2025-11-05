# frozen_string_literal: true

class Player
  def initialize(name, health, damage, level)
    @name = name
    @health = health
    @damage = damage
    @level = level
  end

  def print_name
    puts "player name is #{@name}"
  end

  def print_health
    puts "player's health is #{@health}"
  end

  def print_damage
    puts "player's health is #{@damage} damaged"
  end

  def print_level
    puts "player's level is #{@level}"
  end
end
