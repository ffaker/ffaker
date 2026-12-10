# frozen_string_literal: true

module FFaker
  # Generates Greek addresses.
  module AddressGR
    include FFaker::Address

    extend ModuleUtils
    extend self

    STREET_PREFIX = %w[Οδός Πάροδος].freeze
    STREET_NUMBER = %w[# ## ###].freeze
    STATE = REGION

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressGR.zip_code #=> "88121"
    def zip_code
      FFaker.numerify '#####'
    end

    # A region name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressGR.region #=> "Αττική"
    def region
      fetch_sample(STATE)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressGR.city #=> "Τύρναβος"
    def city
      fetch_sample(CITY)
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressGR.street_name #=> "Ακρίτα Τάκη"
    def street_name
      fetch_sample(STREET)
    end

    # A building number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressGR.street_nbr #=> "912"
    def street_nbr
      FFaker.numerify(fetch_sample(STREET_NUMBER))
    end

    # A street name followed by a building number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressGR.street_address #=> "Πάροδος Δικαστηρίων, 65"
    def street_address
      "#{fetch_sample(STREET_PREFIX)} #{street_name}, #{street_nbr}"
    end
  end
end
