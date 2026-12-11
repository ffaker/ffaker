# frozen_string_literal: true

require_relative 'utils/lorem_utils'

module FFaker
  # Generates Italian placeholder text.
  module LoremIT
    include LoremUtils

    extend ModuleUtils
    extend self

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremIT.word #=> "fusibile"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremIT.words #=> ["voi", "udito", "giudice"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end
  end
end
