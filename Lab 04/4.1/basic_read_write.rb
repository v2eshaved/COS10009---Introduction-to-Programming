def write_data_to_file(filename)
  a_file = File.new(filename, "w")
  a_file.puts('5')
  a_file.puts('Fred')
  a_file.puts('Sam')
  a_file.puts('Jill')
  a_file.puts('Jenny')
  a_file.puts('Zorro')
  a_file.close()
end

def read_data_from_file(filename)
  a_file = File.new(filename, "r")
  count = a_file.gets.to_i()
  index = 0
  while(index < count)
    puts(a_file.gets())
    index += 1
  end
  a_file.close()
end

def main()
  filename = "mydata.txt"
  write_data_to_file(filename)
  read_data_from_file(filename)

end

main()

