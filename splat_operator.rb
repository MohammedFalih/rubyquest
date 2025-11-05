puts "Splat Operator: "

def splat_1(*args)
  if args.count == 1
    puts "1 argument"
  elsif args.count == 2
    puts "2 arguments"
  elsif args.count == 3
    puts "3 arguments"
  else
    puts "Lots of arguments."
  end
end

splat_1(2, 3, 3, 4, 6)

puts "Splat operator with start and end: "

def splat_2(first, *args, last)
  # puts first + last
  if args.count == 1
    puts "1 argument"
  elsif args.count == 2
    puts "2 argument"
  else
    puts "#{args.count} arguments"
  end
end

splat_2("2", "3", "4", "m", "5")
