# frozen_string_literal: true

class Animal
  attr_accessor :name

  def initialize(name)
    @name = name
  end

  def speak
    'hello'
  end
end

class Dog < Animal
  attr_accessor :color

  def initialize(name, color)
    # super       #super automatically forwards the arguments that were passed to the method from which super is called (initialize method)
    super(name)
    @color = color
  end

  def speak
    "#{super} this is dog"
  end
end

tom = Dog.new('Tom', 'Blonde')
puts tom.name
puts tom.color
puts tom.speak
