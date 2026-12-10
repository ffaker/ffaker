# frozen_string_literal: true

module FFaker
  # Generates imperial unit names and abbreviations.
  module UnitEnglish
    include FFaker::Unit

    extend ModuleUtils
    extend self

    LENGTH_UNITS = [
      { name: 'inch', abbreviation: 'in' },
      { name: 'foot', abbreviation: 'ft' },
      { name: 'yard', abbreviation: 'yd' },
      { name: 'furlong', abbreviation: 'fur' },
      { name: 'mile', abbreviation: 'mi' }
    ].freeze
    MASS_UNITS = [
      { name: 'grains', abbreviation: 'gr' },
      { name: 'ounces', abbreviation: 'oz' },
      { name: 'pounds', abbreviation: 'lb' },
      { name: 'hundredweight', abbreviation: 'cwt' },
      { name: 'ton', abbreviation: 't' }
    ].freeze
    LIQUID_UNITS = [
      { name: 'fluid ounce', abbreviation: 'fl oz' },
      { name: 'gill', abbreviation: 'gi' },
      { name: 'pint', abbreviation: 'pt' },
      { name: 'quart', abbreviation: 'qt' }
    ].freeze
    VOLUME_UNITS = [
      { name: 'cubic inch', abbreviation: 'CI' },
      { name: 'cubic foot', abbreviation: 'CFT' },
      { name: 'cubic yard', abbreviation: 'CY' }
    ].freeze
    AREA_UNITS = [
      { name: 'square inch', abbreviation: 'sq in' },
      { name: 'square foot', abbreviation: 'sq ft' },
      { name: 'square yard', abbreviation: 'sq yd' },
      { name: 'acre', abbreviation: 'ac' },
      { name: 'section', abbreviation: 's' },
      { name: 'square mile', abbreviation: 'sq mi' },
      { name: 'township', abbreviation: 'twp' }
    ].freeze

    # An imperial unit of mass.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.mass_name #=> "ounces"
    def mass_name
      mass[:name]
    end

    # The abbreviation of an imperial unit of mass.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.mass_abbr #=> "t"
    def mass_abbr
      mass[:abbreviation]
    end

    # An imperial unit of length.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.length_name #=> "yard"
    def length_name
      length[:name]
    end

    # The abbreviation of an imperial unit of length.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.length_abbr #=> "fur"
    def length_abbr
      length[:abbreviation]
    end

    # An imperial unit of liquid volume.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.liquid_name #=> "fluid ounce"
    def liquid_name
      liquid[:name]
    end

    # The abbreviation of an imperial unit of liquid volume.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.liquid_abbr #=> "fl oz"
    def liquid_abbr
      liquid[:abbreviation]
    end

    # An imperial unit of volume.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.volume_name #=> "cubic inch"
    def volume_name
      volume[:name]
    end

    # The abbreviation of an imperial unit of volume.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.volume_abbr #=> "CY"
    def volume_abbr
      volume[:abbreviation]
    end

    # An imperial unit of area.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.area_name #=> "acre"
    def area_name
      area[:name]
    end

    # The abbreviation of an imperial unit of area.
    #
    # @return [String]
    # @example
    #   FFaker::UnitEnglish.area_abbr #=> "twp"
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
