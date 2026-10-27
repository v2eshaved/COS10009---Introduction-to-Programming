require './input_functions'

# It is suggested that you put together code from your
# previous tasks to start this. eg:
# 8.1T Read Album with Tracks

# Use the code from last week's tasks to complete this:
# eg: 6.2, 3.1T

module Genre
  POP, CLASSIC, JAZZ, ROCK = *1..4
end

GENRE_NAMES = ['Null', 'Pop', 'Classic', 'Jazz', 'Rock']

class Album
# NB: you will need to add tracks to the following and the initialize()
  attr_accessor :title, :artist, :genre, :year_released, :tracks, :number

 def initialize(title, artist, genre, year_released, tracks, number)
    @title = title
    @artist = artist
    @genre = genre
    @year_released = year_released
    @tracks = tracks
    @number = number
  end
end

class Track
  attr_accessor :name, :location, :number

  def initialize(name, location, number)
    @name = name 
    @location = location
    @number = number
  end
end

def read_tracks(music_file)
  tracks = []
  track_count = music_file.gets.to_i
  
  track_number = 1
  while (track_number <= track_count)
    name = music_file.gets.chomp
    location = music_file.gets.chomp
    track = Track.new(name, location, track_number)
    tracks << track
    track_number += 1
  end
  return tracks
end

def read_albums(music_file)
  albums = []
  album_count = music_file.gets.to_i

  album_number = 1
  while album_number <= album_count
    artist = music_file.gets.chomp
    title = music_file.gets.chomp
    year_released = music_file.gets.chomp
    genre = music_file.gets.to_i
    tracks = read_tracks(music_file)

    album = Album.new(title, artist, genre, year_released, tracks, album_number)
    albums << album
    album_number += 1
  end

  return albums
end

def print_album(album)
    puts("#{album.number}: Title: #{album.title} Artist: #{album.artist} Genre: #{GENRE_NAMES[album.genre]}")
end

def print_albums(albums)
  index = 0
  while index < albums.length
    print_album(albums[index])
    index += 1
  end
end

def print_tracks(tracks)
  index = 0
  while index < tracks.length
    track = tracks[index]
    puts("#{track.number} Track name: #{track.name}")
    index += 1
  end
end

def filter_albums_by_genre(albums, genre)
  result = []
  index = 0

  while index < albums.length
    if albums[index].genre == genre
     result << albums[index]
    end
    index += 1
  end

  return result
end

def print_album_list(albums)
  index = 0
  while index < albums.length
    print_album(albums[index])
    index += 1
  end
end

def display_albums_by_genre(albums)
  puts("Genres:")

  index = 1
  while index < GENRE_NAMES.length
    puts("#{index}. #{GENRE_NAMES[index]}")
    index += 1
  end

  choice = read_integer_in_range("Pick a Genre:",  1,  GENRE_NAMES.length - 1)

  puts("Albums in Genre: #{GENRE_NAMES[choice]}")
  
  index = 0
  while index < albums.length
    if albums[index].genre == choice
      print_album(albums[index])
    end
    index += 1
  end
end

def select_and_play_track(albums)
  print_albums(albums)

  puts("Select Album")
  album_choice = read_integer("Enter album number:")
  selected_album = albums[album_choice - 1]

  if selected_album.nil?
    puts("Album not found.")
    return
  end

  puts("Title: #{selected_album.title} Artist: #{selected_album.artist} Genre: #{GENRE_NAMES[selected_album.genre]}")

  print_tracks(selected_album.tracks)

  puts("Select a Track to play:")
  track_choice = read_integer("")
  selected_track = selected_album.tracks[track_choice - 1]

  if selected_track.nil?
    puts("Track not found.")
    return
  end

  puts("Playing track #{selected_track.name} from album #{selected_album.title}")
  sleep(3)
end

def display_albums(albums)
    finished = false
    begin
      puts('Display Albums Menu:')
      puts('1 Display All Albums')
      puts('2 Display Albums by Genre')
      puts('3 Return to Main Menu')

      choice = read_integer_in_range("Please enter your choice:", 1, 3)
      
      case choice
      when 1
        print_albums(albums)
      when 2
        display_albums_by_genre(albums)
      when 3
        finished = true
      end
    end until finished
end

def main()
  albums = []
  finished = false
  
  begin
    puts('Main Menu:')
    puts('1 Read in Albums')
    puts('2 Display Albums')
    puts("3 Select an Album to play")
    puts('5 Exit the application')

    choice = read_integer_in_range("Please enter your choice:", 1, 5)
    
    case choice
    when 1
      file_name = read_string("Enter a file path to an Album: ")
      music_file = File.new(file_name, "r")
      albums = read_albums(music_file)
      music_file.close
      puts("4 albums loaded. Press enter to continue. ")
    when 2
      display_albums(albums)
    when 3
      select_and_play_track(albums)
    when 5
      finished = true
    end
  end until finished
end

main()  
