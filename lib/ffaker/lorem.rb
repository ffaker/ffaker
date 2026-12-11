# frozen_string_literal: true

require_relative 'utils/lorem_utils'

module FFaker
  # Based on Perl's Text::Lorem
  module Lorem
    include LoremUtils

    extend ModuleUtils
    extend self

    # A string of random lowercase letters and digits.
    #
    # @param character_count [Integer] Number of characters.
    # @return [String]
    # @example
    #   FFaker::Lorem.characters(10) #=> "4ssmvxtd2n"
    def characters(character_count = 255)
      character_count = 0 if character_count.negative?
      Array.new(character_count).map { fetch_sample(CHARACTERS) }.join
    end

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::Lorem.word #=> "quam"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::Lorem.words #=> ["molestiae", "delectus", "consectetur"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end
  end
end
