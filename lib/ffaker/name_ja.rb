# frozen_string_literal: true

module FFaker
  # Generates Japanese names.
  module NameJA
    extend ModuleUtils
    extend self

    # A given name.
    #
    # @return [String]
    # @example
    #   FFaker::NameJA.first_name #=> "陽向"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A family name.
    #
    # @return [String]
    # @example
    #   FFaker::NameJA.last_name #=> "今西"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A full name with the family name first, without spaces.
    #
    # @return [String]
    # @example
    #   FFaker::NameJA.last_first #=> "成田優衣"
    def last_first
      "#{last_name}#{first_name}"
    end

    alias name last_first
  end
end
