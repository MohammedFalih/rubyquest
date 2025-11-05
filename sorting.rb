mobiles = ['samsung', 'apple', 'nokia', 'oneplus', 'huawei']
puts 'Ascending order: '
print mobiles.sort!
puts "\nDescending order: "
print mobiles.sort! { |a,b| b <=> a}
