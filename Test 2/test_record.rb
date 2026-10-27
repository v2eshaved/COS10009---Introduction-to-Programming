require './nco' # put your record definition in nco.rb

def main()
    # put your code here
  nco = NCO.new
  nco.name = "Frank Wright"
  nco.rank = Rank_names[Rank::LANCE_CORPORAL]
  nco.highest_award = Award_names[Award::VC]

  
  puts nco.name
  puts nco.rank
  puts nco.highest_award
end

main()
