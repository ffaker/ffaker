# frozen_string_literal: true

module FFaker
  # Generates music genres, albums, artists and songs.
  module Music
    extend ModuleUtils
    extend self

    # A music genre.
    #
    # @return [String]
    # @example
    #   FFaker::Music.genre #=> "R&B"
    def genre
      fetch_sample(GENRES)
    end

    # An album title.
    #
    # @return [String]
    # @example
    #   FFaker::Music.album #=> "Sticky Drama"
    def album
      fetch_sample(ALBUMS)
    end

    # An artist name.
    #
    # @return [String]
    # @example
    #   FFaker::Music.artist #=> "Robot Koch"
    def artist
      fetch_sample(ARTISTS)
    end

    # A song title.
    #
    # @return [String]
    # @example
    #   FFaker::Music.song #=> "Omen"
    def song
      fetch_sample(SONGS)
    end
  end
end
