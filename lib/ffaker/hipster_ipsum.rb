# frozen_string_literal: true

module FFaker
  # thanks to http://hipsteripsum.me
  module HipsterIpsum
    include Lorem

    extend ModuleUtils
    extend self

    # A hipster-themed word.
    #
    # @return [String]
    # @example
    #   FFaker::HipsterIpsum.word #=> "mustache"
    def word
      fetch_sample(HIPSTER_WORDS)
    end

    # An array of hipster-themed words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::HipsterIpsum.words #=> ["you probably haven't h...", "vinyl", "VHS"]
    def words(num = 3)
      fetch_sample(HIPSTER_WORDS, count: num)
    end
  end
end
