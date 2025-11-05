# frozen_string_literal: true

puts 'Accessor methods'

class Cat
  def initialize(breed)
    @breed = breed
  end

  # no need to mention get it cat be name or any other name as you want
  def get_name
    @breed
  end

  # same applies here but after the method name "=(params)" is must to set the name
  def set_name=(breed)
    @breed = breed
  end
end

breed_1 = Cat.new('persian')
breed_1.set_name = 'Persian'
puts breed_1.get_name

class Bird
  attr_writer :name
end

bird = Bird.new
puts bird.name = 'Pigeon'

puts "\n\nAttribute Accessors: \n\n"

class Shirt
  attr_accessor :brand, :size, :color

  @@product_sold = 0; # this is class variable which is created using two @@

  def initialize(brand, size, color)
    @brand = brand
    @size = size
    @color = color
    @@product_sold += 1
  end

  def change_info(brand, size, color)
    @brand = brand
    @color = color
    @size = size
  end

  def order
    puts "Customer ordered #{size} sized #{brand} #{color} shirt."
  end

  def self.sales
    @@product_sold
  end
end

puts 'can accessed through this'
shirt = Shirt.new('USPA', 'L', 'Red')
Shirt.new('Superdry', 'L', 'blue')
puts shirt.brand
puts shirt.order

puts 'after changing info: '
shirt.change_info('peter england', 'brown', 'L')
puts shirt.order

print 'Instance count: '
puts Shirt.sales
