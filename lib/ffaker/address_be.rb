# frozen_string_literal: true

module FFaker
  # Generates Belgian addresses.
  module AddressBE
    include FFaker::Address

    extend ModuleUtils
    extend self

    STREET_NBR_FORMATS = ['##', '#', '#a', '#b', '###'].freeze
    APPARTMENT_NUMBER_FORMATS = ['#', '##'].freeze

    # A postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBE.postal_code #=> "6847"
    def postal_code
      FFaker::String.from_regexp(/[1-9]\d{3}/)
    end

    # A postal code. Same as {#postal_code}.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBE.zip_code #=> "9448"
    def zip_code
      postal_code
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBE.street_name #=> "Normandstraat"
    def street_name
      name = fetch_sample([true, false]) ? NameNL.last_name : NameNL.first_name
      name + street_suffix
    end

    # A street name followed by a building number.
    #
    # @param include_secondary [Boolean] Whether to append an apartment or unit number.
    # @return [String]
    # @example
    #   FFaker::AddressBE.street_address       #=> "Kiyokostraat 359"
    #   FFaker::AddressBE.street_address(true) #=> "Kiyokostraat 359 bus 4"
    def street_address(include_secondary = false)
      str = "#{street_name} #{building_number}"
      include_secondary ? "#{str} bus #{appartment_number}" : str
    end

    # A street type suffix, such as "straat".
    #
    # @return [String]
    # @example
    #   FFaker::AddressBE.street_suffix #=> "straat"
    def street_suffix
      case rand(0..19)
      when 0 then 'weg'
      when 1 then 'steenweg'
      when 2 then 'baan'
      when 3 then 'pad'
      when 4 then 'laan'
      else 'straat'
      end
    end

    # A building number, sometimes with a letter.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBE.building_number #=> "8"
    def building_number
      FFaker.numerify(fetch_sample(STREET_NBR_FORMATS))
    end

    # An apartment or mailbox (bus) number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBE.appartment_number #=> "12"
    def appartment_number
      FFaker.numerify(fetch_sample(APPARTMENT_NUMBER_FORMATS))
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBE.city #=> "Nandrin"
    def city
      fetch_sample(CITY)
    end

    # A province name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBE.province #=> "Luxembourg"
    def province
      fetch_sample(PROVINCE)
    end
  end
end
