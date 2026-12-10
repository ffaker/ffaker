# frozen_string_literal: true

module FFaker
  # Thanks to Snoop Dogg
  module DizzleIpsum
    extend Lorem

    extend ModuleUtils
    extend self

    # A word or phrase in Snoop Dogg slang.
    #
    # @return [String]
    # @example
    #   FFaker::DizzleIpsum.word #=> "nothing can save ya"
    def word
      fetch_sample(DIZZLE_WORDS)
    end

    # An array of words or phrases in Snoop Dogg slang.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::DizzleIpsum.words #=> ["every single one", "realer", "gizzo"]
    def words(num = 3)
      fetch_sample(DIZZLE_WORDS, count: num)
    end
  end
end
