class Mobiles
  def initialize(brand, model, storage)
    @brand = brand
    @model = model
    @storage = storage
  end

  def print
    puts "Introducing the brand new #{@brand} #{@model}(#{@storage})"
  end

  def imei_info
    information
  end

  private

  def information
    puts "The IMEI number is 239759297593"
  end

  protected

  def message
    puts "thanks for buying"
  end
end

mobile1 = Mobiles.new("Samsung", "S24 ultra", "1TB")
mobile1.print
mobile1.imei_info