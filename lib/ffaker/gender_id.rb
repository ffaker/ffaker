# frozen_string_literal: true

module FFaker
  # Generates genders in Indonesian.
  module GenderID
    extend ModuleUtils
    extend self

    GENDERS = %w[laki-laki perempuan].freeze

    # A gender.
    #
    # @return [String]
    # @example
    #   FFaker::GenderID.random #=> "perempuan"
    def random
      fetch_sample(GENDERS)
    end

    alias maybe random
    alias sample random
  end
end
