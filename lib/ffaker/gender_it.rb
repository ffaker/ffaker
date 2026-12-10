# frozen_string_literal: true

module FFaker
  # Generates genders in Italian.
  module GenderIT
    extend ModuleUtils
    extend self

    GENDERS = %w[maschio femmina].freeze

    # A gender.
    #
    # @return [String]
    # @example
    #   FFaker::GenderIT.random #=> "femmina"
    def random
      fetch_sample(GENDERS)
    end

    alias maybe random
    alias sample random
  end
end
