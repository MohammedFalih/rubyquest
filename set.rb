# only add unique values never repeat the values

test_set = Set[1,2]

test_set.add(5)
test_set.add(5)
test_set.add('falih')

test_set.each do |x|
    puts x
end