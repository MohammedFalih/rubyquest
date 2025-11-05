require_relative "weight_conversion"

def main
  weight, unit = get_user_input()
  print_output(weight, unit)
end

main()