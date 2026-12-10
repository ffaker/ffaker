# frozen_string_literal: true

module FFaker
  # Generates Taiwanese names.
  module NameTW
    extend ModuleUtils
    extend self

    # A family name followed by a given name, without spaces.
    #
    # @return [String]
    # @example
    #   FFaker::NameTW.name #=> "姜語彤"
    def name
      "#{last_name}#{first_name}"
    end

    # A given name.
    #
    # @return [String]
    # @example
    #   FFaker::NameTW.first_name #=> "宇翔"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A family name.
    #
    # @return [String]
    # @example
    #   FFaker::NameTW.last_name #=> "卓"
    def last_name
      fetch_sample(LAST_NAMES)
    end
  end
end
