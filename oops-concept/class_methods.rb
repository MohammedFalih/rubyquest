# frozen_string_literal: true

class Person
  def self.info
    puts 'This is class method. Accessed only with the class not the instance of it'
  end
end

puts 'Class methods: '
Person.new
# person.info throws error coz info is the class method
Person.info

class GoodDog
  @@number_of_dogs = 0
  def initialize
    @@number_of_dogs += 1
  end

  # cannot accessed by the instance
  def self.total_dogs
    puts @@number_of_dogs
  end
end
puts "\nClass variables"
puts 'counting: '
puts GoodDog.total_dogs
GoodDog.new
GoodDog.new
puts GoodDog.total_dogs

# Class constants - starts with uppercase
puts 'Constants---'

class Vehicle
  FC_PERIOD = 2010 # this is contansts

  attr_accessor :vehicle, :year

  def initialize(vehicle, year)
    self.vehicle = vehicle
    self.year = year > FC_PERIOD ? 'Expired' : 'Safe to drive'
  end

  # def change
  #     FC_PERIOD = FC_PERIOD * 3
  #     FC_PERIOD
  # end
end

bike = Vehicle.new('bike', 2020)
puts bike.year
# puts bike.change      throws error - dynamic constant assigment


# puts call to_s method by default

class Foo
  def initialize
    'this is Foo class'
  end

  def to_s
    'this method will be called without called by the instance. coz, puts will call the to_s method by default'
  end
end

foo = Foo.new
puts foo
p foo # equivalent to puts foo.inspect

class Veggie
  def to_s
    '43' # should return a string..
  end
end
puts "\n\n"
# to_s method should return a string value. so if we return a non-string value it does not work as expected
# so if you are customizing to_s method it should return a string value avoid non-string values

vegetable = Veggie.new
puts vegetable
puts "veggie is #{vegetable}"
