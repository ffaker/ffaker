# frozen_string_literal: true

require_relative 'utils/lorem_utils'

module FFaker
  # Generates French placeholder text.
  module LoremFR
    include LoremUtils

    extend ModuleUtils
    extend self

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremFR.word #=> "gravi"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremFR.words #=> ["gravi", "était", "sain"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end
  end
end
