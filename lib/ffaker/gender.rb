# frozen_string_literal: true

module FFaker
  # Generates gender identities.
  module Gender
    extend ModuleUtils
    extend self

    GENDERS = %w[male female non-binary agender androgyne bi-gender pan-gender].freeze
    BINARY_GENDERS = %w[male female].freeze

    # A gender identity.
    #
    # @return [String]
    # @example
    #   FFaker::Gender.random #=> "male"
    def random
      fetch_sample(GENDERS)
    end

    # Either "male" or "female".
    #
    # @return [String]
    # @example
    #   FFaker::Gender.binary #=> "male"
    def binary
      fetch_sample(BINARY_GENDERS)
    end

    alias maybe random
    alias sample random
  end
end
