# frozen_string_literal: true

class Person
  attr_accessor :name, :height, :weight, :variable

  def initialize(n, h, w)
    self.name = n
    self.height = h
    self.weight = w
    @variable = 'falih'
  end

  def change_info(n, h, w)
    self.name = n
    self.height = h
    self.weight = w
  end

  def info
    "#{name} weighs #{weight} and is #{height} tall."
  end

  def what_is_self
    self
  end
end
spark = Person.new('Isaac', '180 cm', '75kg')
puts spark.name
puts spark.variable
p spark.what_is_self

# exercise

class MyCar
  attr_accessor :make, :model

  def initialize(make, model)
    self.make = make
    self.model = model
  end

  def intro
    puts "This is all new #{make} #{model}"
  end

  def self.check_mileage(gallons, miles)
    mileage = miles.to_f / gallons
    puts "#{mileage} miles per gallon of gas"
  end
end

new_car = MyCar.new('Toyota', 'Innova')
puts new_car.intro
puts MyCar.check_mileage(10, 250)
