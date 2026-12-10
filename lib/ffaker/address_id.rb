# frozen_string_literal: true

module FFaker
  # Generates Indonesian addresses.
  module AddressID
    include FFaker::Address

    extend ModuleUtils
    extend self

    STREET_PREFIX = %w[Jl Jln].freeze

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressID.zip_code #=> "07125"
    def zip_code
      FFaker.numerify '#####'
    end

    # A province name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressID.state #=> "Kalimantan Selatan"
    def state
      fetch_sample(STATE)
    end

    # A province abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::AddressID.state_abbr #=> "PB"
    def state_abbr
      fetch_sample(STATE_ABBR)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressID.city #=> "Pontianak"
    def city
      fetch_sample(CITY)
    end

    # A street type, such as "Jl".
    #
    # @return [String]
    # @example
    #   FFaker::AddressID.street_prefix #=> "Jl"
    def street_prefix
      fetch_sample(STREET_PREFIX)
    end

    # A street type, name and building number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressID.street #=> "Jln. Mohammad Husni Thamrin, No. 91"
    def street
      "#{street_prefix}. #{fetch_sample(COMMON_STREET_NAMES)}, No. #{rand(1..100)}"
    end
  end
end
