# frozen_string_literal: true

module FFaker
  # Generates healthcare-themed placeholder text.
  module HealthcareIpsum
    include Lorem

    extend ModuleUtils
    extend self

    # A healthcare term.
    #
    # @return [String]
    # @example
    #   FFaker::HealthcareIpsum.word #=> "limited policy"
    def word
      fetch_sample(HEALTHCARE_WORDS)
    end

    # An array of healthcare terms.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::HealthcareIpsum.words #=> ["certificate of coverage", "IPA", "second surgical opinion"]
    def words(num = 3)
      fetch_sample(HEALTHCARE_WORDS, count: num)
    end
  end
end
