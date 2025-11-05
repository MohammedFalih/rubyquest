def merge_sort(array)
  return array if array.length < 2

  mid_index = array.length / 2
  left_sorted = merge_sort(array[0...mid_index])
  right_sorted = merge_sort(array[mid_index..array.length])

  sorted_array = []
  until left_sorted.empty? || right_sorted.empty?
    left_sorted.first <= right_sorted.first ? sorted_array << left_sorted.shift : sorted_array << right_sorted.shift
  end

  sorted_array + left_sorted + right_sorted
end

arr = [1,4,88,65,43,99,40]
p merge_sort(arr)