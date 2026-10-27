# write code that reads in a user's name from the terminal.  If the name matches
# your name or your tutor's name, then print out "<Name> is an awesome name!"
# Otherwise call a function called print_silly_name(name) - which you must write -
# that prints out "<Name> is a " then print 'silly' (60 times) on one long line
# then print ' name.'

def print_silly_name(name):
    index = 0
    # first line: "Vishnu is a"
    print(name + " is a")
    # second line: 60 silly words + "name!"
    while index < 60:
       print("silly ", end="")
       index += 1
    print("name!")

def main():
    # prompt and name on SAME line 
    name = input("What is your name? ")
    if name == "Ted" or name == "Fred":
        print(name + " is an awesome name!")
    else:
        print_silly_name(name)
        
main()
