require 'date'

INCHES = 39.3701

def main
  puts('What is your name?')
  name = gets.chomp
  puts('Your name is ' + name)
  puts('!')
  puts('What is your family name?')
  family_name = gets.chomp.strip
  puts('Your family name is: ' + family_name + '!')
  puts('What year were you born?')
  year_born = gets.chomp.to_i
  age = Date.today.year - year_born
  puts('So you are ' + age.to_s + ' years old')
  puts('Enter your height in metres (i.e as a float):')
  height_m = gets.chomp.to_f
  height_in = height_m * INCHES
  puts('Your height in inches is:')
  puts(height_in)
  puts('Finished')
end

main

