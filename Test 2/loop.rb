
def main()
 # put your code here.
   index = 1
   word = ""

   while index <= 10
     print "Enter character #{index}: "
     ch = gets.chomp
     word = word + ch 
     index += 1
   end

   puts "Concatenated string is: #{word}"
end

main()
