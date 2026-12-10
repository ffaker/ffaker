# frozen_string_literal: true

module FFaker
  # Generates color names in Ukrainian.
  module ColorUA
    extend ModuleUtils
    extend self

    # A color name.
    #
    # @return [String]
    # @example
    #   FFaker::ColorUA.name #=> "лазуровий"
    def name
      fetch_sample(NAMES_LIST)
    end
  end
end
