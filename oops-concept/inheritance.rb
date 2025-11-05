# frozen_string_literal: true

class Animal
  def speak
    'hello'
  end
end

class Cat < Animal
end

zoro = Cat.new
puts zoro.speak

class GoodDog < Animal
  attr_accessor :name

  def initialize(n)
    @name = n
  end

  # over riding speak method from superclass
  def speak
    puts "#{name} says bow!"
  end
end

tom = GoodDog.new('Tom')
tom.speak # when we call the speak method it check whether there is method in object's class first before it looks in superclass
