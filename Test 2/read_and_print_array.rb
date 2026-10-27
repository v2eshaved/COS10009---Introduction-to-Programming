
def print_array(a)
  # put code here
  puts("Printing array elements:")

    index = 0
    while index < a.length
      print(index.to_s + " ")
      puts(a[index])
      index += 1
    end
end

def main()
   # put code to read a string then call print_array here 
  print("Enter a string: ")
  a = gets.chomp
  print_array(a)
end

main()

