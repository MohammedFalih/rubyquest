# frozen_string_literal: true

class Engine
  def start
    puts 'engine starting'
  end
end

class Car
  def initialize
    @engine = Engine.new
  end

  def start
    @engine.start
  end
end

my_car = Car.new
puts 'Composition------'
my_car.start

puts 'Aggregation------'

class Passengers
  def initialize
    puts 'This is Aggregation class.'
  end
end

class Bus
  def initialize(passengers)
    @passengers = passengers
  end
end

passenger = [Passengers.new, Passengers.new]
Bus.new(passenger)
