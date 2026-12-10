# frozen_string_literal: true

module FFaker
  # Generates Danish addresses.
  module AddressDA
    include FFaker::Address

    extend ModuleUtils
    extend self

    REGION = %w[Hovedstaden Sjælland Syddanmark Midtjylland Nordjylland].freeze
    STATE = REGION

    # A four-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.zip_code #=> "8919"
    def zip_code
      FFaker.numerify('####')
    end

    # A four-digit postal code. Same as {#zip_code}.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.post_nr #=> "9952"
    def post_nr
      zip_code
    end

    # A municipality name. Same as {#kommune}.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.state #=> "Egedal"
    def state
      kommune
    end

    # A municipality (kommune) name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.kommune #=> "Rudersdal"
    def kommune
      fetch_sample(KOMMUNE)
    end

    # A region name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.region #=> "Sjælland"
    def region
      fetch_sample(REGION)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.city #=> "Kalundborg"
    def city
      fetch_sample(CITY)
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.street_name #=> "Arresøgårdsvej"
    def street_name
      fetch_sample(STREET)
    end

    # A street address.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.street_address #=> "Rævebakkevej 35"
    def street_address
      "#{street_name} #{rand(0..99)}"
    end

    # A street address, postal code, city, region and country.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDA.full_address #=> "Skandrups Alle 61 7664 Odder Sjælland DANMARK"
    def full_address
      "#{street_address} #{post_nr} #{city} #{region} DANMARK"
    end
  end
end
