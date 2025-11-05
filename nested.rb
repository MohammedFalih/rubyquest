test_scores = [
  [97, 76, 79, 93],
  [79, 84, 76, 79],
  [88, 67, 64, 76],
  [94, 55, 67, 81],
]

teacher_mailboxes = [
  ["Adams", "Baker", "Clark", "Davis"],
  ["Jones", "Lewis", "Lopez", "Moore"],
  ["Perez", "Scott", "Smith", "Young"],
]
# accessing element
puts teacher_mailboxes[0][0]
puts test_scores[1][3]
puts test_scores[-1][-2]
puts teacher_mailboxes[-2][-4]
puts teacher_mailboxes[1][5]
# using dig
puts teacher_mailboxes.dig(3, 1)
# puts teacher_mailboxes[3][1] -- gives NoMethodError

# creating new nested array
puts "mutable: "
mutable = Array.new(3, Array.new(2))
mutable[0][1] = 1000
print mutable
puts "\nimmutable: "

immutable = Array.new(3) { Array.new(3) }
immutable[0][0] = 203
immutable[0][1] = 903
print immutable

# add and remove elements
print "\npush method: "
test_scores.push([100, 100, 100, 100])
test_scores << [20, 30, 40, 50]
test_scores[0].push(500)
print test_scores

print "\npop method: "
test_scores[0].pop
test_scores.pop(2)
print test_scores

# iterating over a nested array
teacher_mailboxes.each_with_index do |row, row_index|
  puts "\nRow: #{row_index} = #{row}"
end

teacher_mailboxes.each_with_index do |row, row_index|
  row.each_with_index do |teacher, column|
    puts "Row: #{row_index} Column: #{column} = #{teacher}"
  end
end

teacher_mailboxes.each do |teacher|
  puts "#{teacher}"
end

# flatten
teacher_mailboxes.flatten.each do |teacher|
  puts "#{teacher} is amazing.."
end

# all method
print "enumerables together: "
print test_scores.all? do |scores|
  scores.any? { |score| score > 80 }
end
print " and "
result = test_scores.any? do |scores|
  scores.all? { |score| score > 80 }
end
puts result
print test_scores
puts
# nested hashed
vehicles = {
  alice: { year: 2019, make: "Toyota", model: "Corolla" },
  blake: { year: 2020, make: "Volkswagen", model: "Beetle" },
  caleb: { year: 2020, make: "Honda", model: "Accord" },
}
puts "Nested hash: #{vehicles}"

# accessing nested hashed
print "accessing nested hashes: "
print vehicles[:alice][:make]
print " and "
print vehicles[:caleb][:model]

# returning nil and nomethod error
print "\n\nno method error: "
# print vehicles[:falih][:make] it gives nomethodError
print vehicles.dig(:falih, :year) # it gives nill

# removing and adding data
puts "\nAdding and removing data:"
vehicles[:falih] = { year: 2021, make: "Ford", model: "fiesta" }
puts vehicles
puts "deleting"
vehicles.delete(:caleb)
puts vehicles

# methods
select = vehicles.select { |name, data| data[:year] > 2020 }
puts "select: #{select}"
collect = vehicles.collect { |name, data| name if data[:year] >= 2020 }
puts "collect: #{collect}"
compact = vehicles.collect { |name, data| name if data[:year] >= 2020 }.compact
puts "collect with compact: #{compact}"
filter = vehicles.filter_map { |name, data| name if data[:year] < 2020 }
puts "filter: #{filter}"
