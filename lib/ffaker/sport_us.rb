# frozen_string_literal: true

module FFaker
  # Generates sport names in English.
  module SportUS
    extend ModuleUtils
    extend self

    # A sport name.
    #
    # @return [String]
    # @example
    #   FFaker::SportUS.name #=> "Canoe Sprint"
    def name
      fetch_sample(NAMES)
    end
  end
end
