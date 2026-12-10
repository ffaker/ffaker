# frozen_string_literal: true

module FFaker
  # Generates character and Stand names from JoJo's Bizarre Adventure.
  module JoJo
    extend ModuleUtils
    extend self

    # A character name.
    #
    # @return [String]
    # @example
    #   FFaker::JoJo.full_name #=> "Paolo Bucciarati"
    def full_name
      fetch_sample(FULL_NAMES)
    end

    # A character first name.
    #
    # @return [String]
    # @example
    #   FFaker::JoJo.first_name #=> "Seizo"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A character last name.
    #
    # @return [String]
    # @example
    #   FFaker::JoJo.last_name #=> "Harada"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A Stand name.
    #
    # @return [String]
    # @example
    #   FFaker::JoJo.stand #=> "Aerosmith"
    def stand
      fetch_sample(STANDS)
    end
  end
end
