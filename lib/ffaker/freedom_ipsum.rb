# frozen_string_literal: true

require_relative 'lorem'

module FFaker
  # Generates American-themed placeholder text.
  module FreedomIpsum
    include Lorem

    extend ModuleUtils
    extend self

    # An American-themed word or phrase.
    #
    # @return [String]
    # @example
    #   FFaker::FreedomIpsum.word #=> "Dale Earnhardt Jr"
    def word
      fetch_sample(FREEDOM_WORDS)
    end

    # An array of American-themed words or phrases.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::FreedomIpsum.words #=> ["Championship Pro Bass ...", "dual-wielded machine guns", "Marlboro reds"]
    def words(num = 3)
      fetch_sample(FREEDOM_WORDS, count: num)
    end
  end
end
