# frozen_string_literal: true

module FFaker
  # Generates Chinese names.
  module NameCN
    extend ModuleUtils
    extend self

    # A family name followed by a given name, without spaces.
    #
    # @return [String]
    # @example
    #   FFaker::NameCN.name #=> "亭毓牟"
    def name
      "#{first_name}#{last_name}"
    end

    # A given name.
    #
    # @return [String]
    # @example
    #   FFaker::NameCN.first_name #=> "初帆"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A family name.
    #
    # @return [String]
    # @example
    #   FFaker::NameCN.last_name #=> "浦"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A full name with the family name first, without spaces.
    #
    # @return [String]
    # @example
    #   FFaker::NameCN.last_first #=> "狂夙忠"
    def last_first
      "#{last_name}#{first_name}"
    end
  end
end
