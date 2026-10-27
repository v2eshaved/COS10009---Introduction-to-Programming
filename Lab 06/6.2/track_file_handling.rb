class Track
  attr_accessor :name, :location

  def initialize(name, location)
    @name = name
    @location = location
  end
end

# reads in a single track from the given file.
def read_single_track(a_file)
  name = a_file.gets.chomp
  location = a_file.gets.chomp
  track = Track.new(name, location)
  return track
end

# Returns an array of tracks read from the given file
def read_tracks(music_file)
  count = music_file.gets.to_i
  tracks = Array.new

  index = 0
  while index < count
    track = read_single_track(music_file)
    tracks << track
    index += 1
  end

  return tracks
end

# Takes a single track and prints it to the terminal
def print_track(track)
  puts(track.name)
  puts(track.location)
end

# Takes an array of tracks and prints them to the terminal
def print_all_tracks(tracks)
  index = 0
  while index < tracks.length
    print_track(tracks[index])
    index += 1
  end
end

# Open the file and read in the tracks then print them
def main
  a_file = File.new("input.txt", "r") # open for reading
  tracks = read_tracks(a_file)
  print_all_tracks(tracks)
  a_file.close
end

main


