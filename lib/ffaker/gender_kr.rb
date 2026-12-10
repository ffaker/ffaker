# frozen_string_literal: true

module FFaker
  # Generates genders in Korean.
  module GenderKR
    extend ModuleUtils
    extend self

    GENDERS = %w[남 녀].freeze

    # A gender.
    #
    # @return [String]
    # @example
    #   FFaker::GenderKR.random #=> "남"
    def random
      fetch_sample(GENDERS)
    end

    alias maybe random
    alias sample random
  end
end
