# frozen_string_literal: true

require_relative 'utils/lorem_utils'

module FFaker
  # Based on Perl's Text::Lorem
  module LoremAR
    include LoremUtils

    extend ModuleUtils
    extend self

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremAR.word #=> "واتّجه"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremAR.words #=> ["يتم", "المنتصرة", "ربع"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end
  end
end
