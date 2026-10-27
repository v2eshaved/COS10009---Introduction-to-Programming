
# make sure you use the following enumeration and array your code:

module Genre
  POP, CLASSIC, JAZZ, ROCK = *1..4
end

Genre_names = ['Null', 'Pop', 'Classic', 'Jazz', 'Rock'].freeze

def main()

  puts("This code will read in a number and tell you which genre it represents")
  puts("The code will then list how many albums match that genre")

  finished = false
  while (!finished)

    puts("Enter a genre number (1-4):")
    genre_code = gets().to_i()

    album_count = 0

    # put a Case statement here
    case genre_code
    when Genre::POP
      album_count = 4
      puts("The genre you entered is " + Genre_names[genre_code])
    when Genre::CLASSIC
      album_count = 4
      puts("The genre you entered is " + Genre_names[genre_code])
    when Genre::JAZZ, Genre::ROCK
      album_count = 1
      puts("The genre you entered is " + Genre_names[genre_code])
    else 
      puts("Invalid Genre number")
    end
    # Make sure you use the enumeration and the array above - use the code below which
    # we will explain in the next lecture:

    puts("There are #{album_count} of these albums")
    
    puts("Do you want to enter another genre? (Y or N)")
    answer = gets().chomp.upcase
    
    # Put an if-else statement here - if the user enters
    if answer == "Y"
      puts("Lets do it again!")
    else
      puts("Goodbye")
      finished = true
    end
    # Y print: "Lets do it again!" otherwise print ("Goodbye")
    # if you say goodbye make sure you finish after that!

  end
end


main()

