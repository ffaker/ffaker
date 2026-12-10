# frozen_string_literal: true

module FFaker
  # Generates metric unit names and abbreviations.
  module UnitMetric
    include FFaker::Unit

    extend ModuleUtils
    extend self

    LENGTH_UNITS = [
      { name: 'millimeters', abbreviation: 'mm' },
      { name: 'centimeters', abbreviation: 'cm' },
      { name: 'meters', abbreviation: 'm' },
      { name: 'kilometers', abbreviation: 'km' }
    ].freeze
    MASS_UNITS = [
      { name: 'gram', abbreviation: 'g' },
      { name: 'kilogram', abbreviation: 'kg' },
      { name: 'metric ton', abbreviation: 'mt' }
    ].freeze
    LIQUID_UNITS = [
      { name: 'milliliters', abbreviation: 'ml' },
      { name: 'liters', abbreviation: 'L' }
    ].freeze
    VOLUME_UNITS = [
      { name: ' cubic centimeters', abbreviation: 'cm^3' },
      { name: 'cubic meters', abbreviation: 'm^3' }
    ].freeze
    AREA_UNITS = [
      { name: 'centimeters squared', abbreviation: 'cm^2' },
      { name: 'meters squared', abbreviation: 'm^2' },
      { name: 'hectares', abbreviation: 'ha' },
      { name: 'kilometers', abbreviation: 'km' }
    ].freeze

    # A metric unit of mass.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.mass_name #=> "kilogram"
    def mass_name
      mass[:name]
    end

    # The abbreviation of a metric unit of mass.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.mass_abbr #=> "mt"
    def mass_abbr
      mass[:abbreviation]
    end

    # A metric unit of length.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.length_name #=> "centimeters"
    def length_name
      length[:name]
    end

    # The abbreviation of a metric unit of length.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.length_abbr #=> "km"
    def length_abbr
      length[:abbreviation]
    end

    # A metric unit of liquid volume.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.liquid_name #=> "milliliters"
    def liquid_name
      liquid[:name]
    end

    # The abbreviation of a metric unit of liquid volume.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.liquid_abbr #=> "L"
    def liquid_abbr
      liquid[:abbreviation]
    end

    # A metric unit of volume.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.volume_name #=> "cubic meters"
    def volume_name
      volume[:name]
    end

    # The abbreviation of a metric unit of volume.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.volume_abbr #=> "m^3"
    def volume_abbr
      volume[:abbreviation]
    end

    # A metric unit of area.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.area_name #=> "kilometers"
    def area_name
      area[:name]
    end

    # The abbreviation of a metric unit of area.
    #
    # @return [String]
    # @example
    #   FFaker::UnitMetric.area_abbr #=> "m^2"
    def area_abbr
      area[:abbreviation]
    end

    private

    def length
      fetch_sample(LENGTH_UNITS)
    end

    def mass
      fetch_sample(MASS_UNITS)
    end

    def liquid
      fetch_sample(LIQUID_UNITS)
    end

    def volume
      fetch_sample(VOLUME_UNITS)
    end

    def area
      fetch_sample(AREA_UNITS)
    end
  end
end
