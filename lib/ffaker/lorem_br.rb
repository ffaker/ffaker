# frozen_string_literal: true

require_relative 'utils/lorem_utils'

module FFaker
  # Based on Perl's Text::Lorem
  module LoremBR
    include LoremUtils

    extend ModuleUtils
    extend self

    # A string of random characters.
    #
    # @param character_count [Integer] Number of characters.
    # @return [String]
    # @example
    #   FFaker::LoremBR.characters #=> "zgc7hnpp297slkdwlvgfwrk67m1untsdfp7j7rkesy1yzg6z0b45wc7ljjujsuh44onjk3twzzsd..."
    def characters(character_count = 255)
      character_count = 0 if character_count.negative?
      Array.new(character_count).map { fetch_sample(CHARACTERS) }.join
    end

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremBR.word #=> "ocorrem"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremBR.words #=> ["denunciamos", "labuta", "ame"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end
  end
end
