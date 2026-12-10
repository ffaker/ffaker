# frozen_string_literal: true

module FFaker
  # Generates airline names and flight numbers.
  module Airline
    extend ModuleUtils
    extend self

    # An airline name.
    #
    # @return [String]
    # @example
    #   FFaker::Airline.name #=> "Sunexpress Deutschland"
    def name
      fetch_sample(NAMES_LIST)
    end

    # A flight number with a two-letter airline code.
    #
    # @return [String]
    # @example
    #   FFaker::Airline.flight_number #=> "3L 1907"
    def flight_number
      "#{fetch_sample(CODES_LIST)} #{rand(1..3999)}"
    end
  end
end
