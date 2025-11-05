def rock_judger(rocks_arr)
  if rocks_arr.size <= 2
    a = rocks_arr[0]
    b = rocks_arr[-1]
  else
    a = rock_judger(rocks_arr.slice!(0, rocks_arr.size / 2))
    b = rock_judger(rocks_arr)
  end

  return a > b ? a : b
end

def rocks_judger(rock_arr)
  count = rock_arr.length
  a, b = count <= 2 ? [rock_arr[0], rock_arr[-1]] : [rocks_judger(rock_arr.pop(count / 2)), rocks_judger(rock_arr)]

  return a > b ? a : b
end

rocks = [2, 5, 8, 6, 54, 90]
heaviest_rock = rocks_judger(rocks)
puts heaviest_rock
