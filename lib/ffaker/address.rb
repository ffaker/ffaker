# frozen_string_literal: true

module FFaker
  # Generates English street addresses, cities, countries and time zones.
  module Address
    extend ModuleUtils
    extend self

    COMPASS_DIRECTIONS = %w[North East West South].freeze
    CITY_PREFIXES = COMPASS_DIRECTIONS + %w[New Lake Port]
    SEC_ADDR = ['Apt. ###', 'Suite ###'].freeze

    # @deprecated US specific address info. Moved into {AddressUS}
    # @example
    #   FFaker::Address.zip_code #=> "77372"
    def zip_code
      warn '[zip_code] is deprecated. For US addresses please use the AddressUS module'
      FFaker::AddressUS.zip_code
    end

    # A United States state name.
    #
    # @return [String]
    # @example
    #   FFaker::Address.us_state #=> "Delaware"
    # @deprecated Use {AddressUS#state} instead.
    def us_state
      warn '[us_state] is deprecated. For US addresses please use the AddressUS module'
      FFaker::AddressUS.state
    end

    # A United States state abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::Address.us_state_abbr #=> "HI"
    # @deprecated Use {AddressUS#state_abbr} instead.
    def us_state_abbr
      warn '[state_abbr] is deprecated. For US addresses please use the AddressUS module'
      FFaker::AddressUS.state_abbr
    end
    # end US deprecation

    # @example
    #   FFaker::Address.city_prefix #=> "East"
    def city_prefix
      fetch_sample(CITY_PREFIXES)
    end

    # A suffix used to build city names, such as "ville".
    #
    # @return [String]
    # @example
    #   FFaker::Address.city_suffix #=> "mouth"
    def city_suffix
      fetch_sample(CITY_SUFFIXES)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::Address.city #=> "East Margaret"
    def city
      case rand(0..3)
      when 0 then "#{city_prefix} #{Name.first_name}#{city_suffix}"
      when 1 then "#{city_prefix} #{Name.first_name}"
      when 2 then "#{Name.first_name}#{city_suffix}"
      when 3 then "#{Name.last_name}#{city_suffix}"
      end
    end

    # A street type used after the name.
    #
    # @return [String]
    # @example
    #   FFaker::Address.street_suffix #=> "Junctions"
    def street_suffix
      fetch_sample(STREET_SUFFIX)
    end

    # A building number.
    #
    # @return [String]
    # @example
    #   FFaker::Address.building_number #=> "282"
    def building_number
      FFaker.numerify('#' * rand(3..5))
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::Address.street_name #=> "Gene Extensions"
    def street_name
      case rand(0..1)
      when 0 then "#{Name.last_name} #{street_suffix}"
      when 1 then "#{Name.first_name} #{street_suffix}"
      end
    end

    # A building number followed by a street name.
    #
    # @param include_secondary [Boolean] Whether to append an apartment or unit number.
    # @return [String]
    # @example
    #   FFaker::Address.street_address       #=> "2801 Gaylord Lights"
    #   FFaker::Address.street_address(true) #=> "2429 Ziemann Mill Suite 788"
    def street_address(include_secondary = false)
      str = "#{building_number} #{street_name}"
      include_secondary ? "#{str} #{secondary_address}" : str
    end

    # An apartment or suite number.
    #
    # @return [String]
    # @example
    #   FFaker::Address.secondary_address #=> "Apt. 881"
    def secondary_address
      FFaker.numerify(fetch_sample(SEC_ADDR))
    end

    # @deprecated UK specific address info. Moved into {AddressUK}
    # UK Variants
    #
    # @example
    #   FFaker::Address.uk_county #=> "Cleveland"
    def uk_county
      warn '[uk_county] is deprecated. For UK addresses please use the AddressUK module'
      FFaker::AddressUK.county
    end

    # A country of the United Kingdom.
    #
    # @return [String]
    # @example
    #   FFaker::Address.uk_country #=> "Northern Ireland"
    # @deprecated Use {AddressUK#country} instead.
    def uk_country
      warn '[uk_country] is deprecated. For UK addresses please use the AddressUK module'
      FFaker::AddressUK.country
    end

    # A United Kingdom postcode.
    #
    # @return [String]
    # @example
    #   FFaker::Address.uk_postcode #=> "W2J 3HN"
    # @deprecated Use {AddressUK#postcode} instead.
    def uk_postcode
      warn '[uk_postcode] is deprecated. For UK addresses please use the AddressUK module'
      FFaker::AddressUK.postcode
    end
    # end UK deprecation

    # @example
    #   FFaker::Address.neighborhood #=> "North Norridge"
    def neighborhood
      fetch_sample(NEIGHBORHOOD)
    end

    # A country name.
    #
    # @param given_code [String, nil] An ISO 3166-1 alpha-2 code to look up. When nil or unknown, a random country is
    #   returned.
    # @return [String]
    # @example
    #   FFaker::Address.country       #=> "Sao Tome and Principe"
    #   FFaker::Address.country('JP') #=> "Japan"
    def country(given_code = nil)
      country_index = COUNTRY_CODE.index(given_code)
      if given_code && country_index
        COUNTRY[country_index]
      else
        fetch_sample(COUNTRY)
      end
    end

    # An ISO 3166-1 alpha-2 country code.
    #
    # @param given_country [String, nil] A country name to look up. When nil or unknown, a random code is returned.
    # @return [String]
    # @example
    #   FFaker::Address.country_code          #=> "CD"
    #   FFaker::Address.country_code('Japan') #=> "JP"
    def country_code(given_country = nil)
      code_index = COUNTRY.index(given_country)
      if given_country && code_index
        COUNTRY_CODE[code_index]
      else
        fetch_sample(COUNTRY_CODE)
      end
    end

    # An IANA time zone identifier.
    #
    # @return [String]
    # @example
    #   FFaker::Address.time_zone #=> "Asia/Rangoon"
    def time_zone
      fetch_sample(TIME_ZONE)
    end
  end
end
