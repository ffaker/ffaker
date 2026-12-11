# frozen_string_literal: true

module FFaker
  # Generates vehicle makes, models, trims, VINs and other attributes.
  module Vehicle
    # Builds vehicle identification numbers with a valid check digit.
    module VIN
      extend ModuleUtils
      extend self

      # https://en.wikibooks.org/wiki/Vehicle_Identification_Numbers_(VIN_codes)/World_Manufacturer_Identifier_(WMI)
      VALID_WMI_REGIONS = [*'A'..'C', *'J'..'N', 'P', *'R'..'Z', *'1'..'9'].freeze

      VALID_YEAR_CHARS = %w[
        5 6 7 8 9 A B C D E F G H J K L M N P R S T V W X Y 1 2 3 4 5 6 7 8 9
      ].freeze # 2005-2039

      # https://en.wikibooks.org/wiki/Vehicle_Identification_Numbers_(VIN_codes)/Check_digit
      TRANSLITERATION_VALUES = {
        'A' => 1, 'B' => 2, 'C' => 3, 'D' => 4, 'E' => 5, 'F' => 6, 'G' => 7, 'H' => 8,
        'J' => 1, 'K' => 2, 'L' => 3, 'M' => 4, 'N' => 5, 'P' => 7, 'R' => 9,
        'S' => 2, 'T' => 3, 'U' => 4, 'V' => 5, 'W' => 6, 'X' => 7, 'Y' => 8, 'Z' => 9
      }.freeze
      POSITION_WEIGHTS = [8, 7, 6, 5, 4, 3, 2, 10, 0, 9, 8, 7, 6, 5, 4, 3, 2].freeze

      VALID_ALPHA = TRANSLITERATION_VALUES.keys
      VALID_ALPHANUMERIC = [*VALID_ALPHA, *'1'..'9'].freeze

      # Generate a VIN that is compliant with specifications of US Title 49 Section 565.15
      # https://www.govinfo.gov/content/pkg/CFR-2019-title49-vol6/xml/CFR-2019-title49-vol6-part565.xml#seqnum565.15
      #
      # Position  Meaning
      # 1-3       Manufacturer ID aka WMI (alpha and digits)
      # 4-8       Vehicle Description ("For passenger cars ..[position 7].. shall be alphabetic")
      # 9         Check Digit (0-9 or "X")
      # 10        Year (see VIN_VALID_YEARS)
      # 11        Plant of manufacture (alpha and digits)
      # 12-17     Serial number (digits only)
      #
      # I, O and Q are NOT allowed. VIN_VALID_ALPHA has valid alpha characters.
      #
      # @example
      #   FFaker::Vehicle::VIN.vin #=> "A41SLFKX3TL435577"
      def vin
        generated_vin = [world_manufacturer_identifier, vehicle_descriptor, '0', vehicle_identifier].join

        generated_vin[8] = check_digit(generated_vin)

        generated_vin
      end

      private

      def world_manufacturer_identifier
        [fetch_sample(VALID_WMI_REGIONS), fetch_sample(VALID_ALPHANUMERIC, count: 2)].join
      end

      # Position 7 must be alphabetic for passenger cars
      def vehicle_descriptor
        [fetch_sample(VALID_ALPHANUMERIC, count: 3), fetch_sample(VALID_ALPHA), fetch_sample(VALID_ALPHANUMERIC)].join
      end

      # Year of manufacture, plant ID and serial number
      def vehicle_identifier
        [fetch_sample(VALID_YEAR_CHARS), fetch_sample(VALID_ALPHANUMERIC), FFaker.numerify('######')].join
      end

      def check_digit(vin)
        weighted_sum = vin.chars.each_with_index.sum do |char, idx|
          (TRANSLITERATION_VALUES[char] || char).to_i * POSITION_WEIGHTS[idx]
        end
        remainder = weighted_sum % 11
        remainder == 10 ? 'X' : remainder.to_s
      end
    end

    extend ModuleUtils
    extend self

    DRIVETRAINS = %w[4WD 4X4 AWD FWD RWD].freeze
    YEARS = Array('1900'..(::Time.now.year + 1).to_s).freeze
    TRANSMISSIONS_ABBR = %w[AT MT AM CVT].freeze
    CYLINDERS = %w[2 5 6 8].freeze

    # A base paint color.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.base_color #=> "mediumspringgreen"
    def base_color
      FFaker::Color.name
    end

    # A drivetrain abbreviation, such as "FWD".
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.drivetrain #=> "AWD"
    def drivetrain
      fetch_sample(DRIVETRAINS)
    end

    # A manufacturer name.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.make #=> "Ram"
    def make
      fetch_sample(MAKES_LIST)
    end

    # A marketing paint color name: prefixes followed by a base color.
    #
    # @param count [Integer] Number of prefixes.
    # @return [String]
    # @example
    #   FFaker::Vehicle.manufacturer_color #=> "weak vibrant steelblue"
    def manufacturer_color(count = 2)
      # Take two prefixes because it's more fun than one
      (fetch_sample(COLOR_PREFIXES, count: count) + [base_color]).join(' ')
    end
    alias mfg_color manufacturer_color

    # A model name.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.model #=> "RAV4"
    def model
      fetch_sample(MODELS_LIST)
    end

    # A trim level.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.trim #=> "LS"
    def trim
      fetch_sample(TRIMS_LIST)
    end

    # A 17-character vehicle identification number with a valid check digit.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.vin #=> "KUVABHVR78Y837340"
    def vin
      VIN.vin
    end

    # A model year.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.year #=> "1986"
    def year
      fetch_sample(YEARS)
    end

    # A transmission type.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.transmission #=> "Automatic"
    def transmission
      fetch_sample(TRANSMISSIONS_LIST)
    end

    # A transmission type abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.transmission_abbr #=> "AT"
    def transmission_abbr
      fetch_sample(TRANSMISSIONS_ABBR)
    end

    # A number of engine cylinders.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.engine_cylinders #=> "5"
    def engine_cylinders
      fetch_sample(CYLINDERS)
    end

    # An engine displacement in liters.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.engine_displacement #=> "7.5"
    def engine_displacement
      fetch_sample(DISPLACEMENTS_LIST)
    end

    # A fuel type.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.fuel_type #=> "Hydrogen Fuel Cell (FCV)"
    def fuel_type
      fetch_sample(FUEL_TYPES_LIST)
    end

    # An interior upholstery material.
    #
    # @return [String]
    # @example
    #   FFaker::Vehicle.interior_upholstery #=> "PVC"
    def interior_upholstery
      fetch_sample(UPHOLSTERY_LIST)
    end
  end
end
