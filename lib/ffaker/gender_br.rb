# frozen_string_literal: true

module FFaker
  # Generates genders in Brazilian Portuguese.
  module GenderBR
    extend ModuleUtils
    extend self

    GENDERS = %w[feminino masculino].freeze

    # A gender.
    #
    # @return [String]
    # @example
    #   FFaker::GenderBR.random #=> "masculino"
    def random
      fetch_sample(GENDERS)
    end

    alias maybe random
    alias sample random
  end
end
