# frozen_string_literal: true

module FFaker
  # Generates genders in Russian.
  module GenderRU
    extend ModuleUtils
    extend self

    GENDERS = %w[мужчина женщина нонбайнари агендер].freeze
    BINARY_GENDERS = %w[мужчина женщина].freeze

    # A gender identity.
    #
    # @return [String]
    # @example
    #   FFaker::GenderRU.random #=> "мужчина"
    def random
      fetch_sample(GENDERS)
    end

    # Either "male" or "female", in the module's language.
    #
    # @return [String]
    # @example
    #   FFaker::GenderRU.binary #=> "мужчина"
    def binary
      fetch_sample(BINARY_GENDERS)
    end

    alias maybe random
    alias sample random
  end
end
