# frozen_string_literal: true

module FFaker
  # Generates Indian addresses.
  module AddressIN
    include FFaker::Address

    extend ModuleUtils
    extend self

    # A six-digit PIN code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.zip_code #=> "824650"
    def zip_code
      FFaker.numerify('######')
    end

    alias pincode zip_code

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.city #=> "Bhopal"
    def city
      fetch_sample(CITY)
    end

    # A state name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.state #=> "Tamil Nadu"
    def state
      fetch_sample(STATE)
    end

    # A state abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.state_abbr #=> "KL"
    def state_abbr
      fetch_sample(STATE_ABBR)
    end

    # A union territory name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.union_territory #=> "Delhi"
    def union_territory
      fetch_sample(UNION_TERRITORY)
    end

    # A union territory abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.union_territory_abbr #=> "AN"
    def union_territory_abbr
      fetch_sample(UNION_TERRITORY_ABBR)
    end

    # A state or union territory name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.state_and_union_territory #=> "Haryana"
    def state_and_union_territory
      fetch_sample(STATE + UNION_TERRITORY)
    end

    # A state or union territory abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.state_and_union_territory_abbr #=> "LK"
    def state_and_union_territory_abbr
      fetch_sample(STATE_ABBR + UNION_TERRITORY_ABBR)
    end

    # Always "India".
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.country #=> "India"
    def country
      FFaker::Address.country('IN')
    end

    # Always "IN".
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.country_code #=> "IN"
    def country_code
      FFaker::Address.country_code('India')
    end

    # A time zone identifier.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIN.time_zone #=> "Asia/Kolkata"
    def time_zone
      'Asia/Kolkata'
    end
  end
end
