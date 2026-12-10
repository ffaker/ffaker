# frozen_string_literal: true

module FFaker
  # Generates time and temperature unit names and abbreviations.
  module Unit
    extend ModuleUtils
    extend self

    TIME_UNITS = [
      { name: 'Years', abbreviation: 'yr' },
      { name: 'Days', abbreviation: 'd' },
      { name: 'Hours', abbreviation: 'h' },
      { name: 'Minutes', abbreviation: 'm' },
      { name: 'Seconds', abbreviation: 's' },
      { name: 'Milliseconds', abbreviation: 'ms' }
    ].freeze
    TEMPERATURE_UNITS = [
      { name: 'Kelvin', abbreviation: 'K' },
      { name: 'Celsius', abbreviation: 'C' },
      { name: 'Fahrenheit', abbreviation: 'F' }
    ].freeze

    # A unit of time.
    #
    # @return [String]
    # @example
    #   FFaker::Unit.time_name #=> "Seconds"
    def time_name
      time[:name]
    end

    # The abbreviation of a unit of time.
    #
    # @return [String]
    # @example
    #   FFaker::Unit.time_abbr #=> "d"
    def time_abbr
      time[:abbreviation]
    end

    # A temperature scale.
    #
    # @return [String]
    # @example
    #   FFaker::Unit.temperature_name #=> "Kelvin"
    def temperature_name
      temperature[:name]
    end

    # The abbreviation of a temperature scale.
    #
    # @return [String]
    # @example
    #   FFaker::Unit.temperature_abbr #=> "C"
    def temperature_abbr
      temperature[:abbreviation]
    end

    private

    def time
      fetch_sample(TIME_UNITS)
    end

    def temperature
      fetch_sample(TEMPERATURE_UNITS)
    end
  end
end
