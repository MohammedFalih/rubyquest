# frozen_string_literal: true

module Tools
  def say_hello(name)
    puts "hello #{name}"
  end

  def say_bye(name)
    puts "Bye #{name}"
  end
end

include Tools
Tools.say_hello('falih')

module Walkable
  def walk
    'I can walk'
  end
end

module Swimmable
  def swim
    'I can swim'
  end
end

class Fish
  include Swimmable
  def speak
    'I am fish'
  end
end

class Cat
  include Walkable
  def speak
    'I am Cat'
  end
end

cat = Cat.new
puts cat.walk
puts Cat.ancestors

class Dog
  include Swimmable
  include Walkable
end
puts "\nDog Ancestors=="
puts Dog.ancestors
