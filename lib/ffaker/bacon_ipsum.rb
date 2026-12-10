# frozen_string_literal: true

module FFaker
  # Thanks to http://baconipsum.com/
  module BaconIpsum
    include Lorem

    extend ModuleUtils
    extend self

    # A bacon-themed word.
    #
    # @return [String]
    # @example
    #   FFaker::BaconIpsum.word #=> "swine"
    def word
      fetch_sample(BACON_WORDS)
    end

    # An array of bacon-themed words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::BaconIpsum.words #=> ["shoulder", "chuck", "prosciutto"]
    def words(num = 3)
      fetch_sample(BACON_WORDS, count: num)
    end
  end
end
