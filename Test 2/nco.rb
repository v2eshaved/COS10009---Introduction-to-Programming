
module Rank
    PRIVATE, LANCE_CORPORAL, CORPORAL, SERGEANT, STAFF_SERGEANT = *0..4
end

Rank_names = ["Private", "Lance-Corporal", "Corporal", "Sergeant", "Staff_Sergeant"]

module Award
    VC, UNIT, THEATRE, CAMPAIGN, BATTLE = *0..4
end

Award_names = ["Victoria Cross", "Unit", "Theatre", "Campaign", "Battle"]

class NCO
  attr_accessor :name, :rank, :highest_award
end


# Put your NCO record definition here
# use the keywords class and attr_accessor
# remember each field must have a : before it e.g :field
# Don't have an initialize() method.

