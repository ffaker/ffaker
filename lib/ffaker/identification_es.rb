# frozen_string_literal: true

module FFaker
  # Generates Spanish identification data.
  module IdentificationES
    extend ModuleUtils
    extend self

    GENDERS = %w[Hombre Mujer].freeze

    # Either "Hombre" or "Mujer".
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationES.gender #=> "Mujer"
    def gender
      fetch_sample(GENDERS)
    end
  end
end
