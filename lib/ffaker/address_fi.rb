# frozen_string_literal: true

module FFaker
  # List of countries is from Freebase:
  # https://www.googleapis.com/freebase/v1/mqlread?lang=/lang/fi&query=[%7B%22name%22:null,%22type%22:%22/location/country%22%7D]
  # Streetnames are from areacode 32100 (http://posti.fi/postipalvelee/tyokalut/postinumerohaku/)
  # List of cities is from http://fi.wikipedia.org/wiki/Luettelo_Suomen_kaupungeista
  module AddressFI
    include FFaker::Address

    extend ModuleUtils
    extend self

    STREET_NBR_FORMATS = ['##', '#', '# a', '# b', '###', '# a #', '# b #'].freeze

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFI.zip_code #=> "08165"
    def zip_code
      FFaker.numerify('#####')
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFI.city #=> "Jämsä"
    def city
      fetch_sample(CITY)
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFI.street_name #=> "Köllintie"
    def street_name
      fetch_sample(STREET)
    end

    # A street address.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFI.street_address #=> "Rantatie 8 b 5"
    def street_address
      "#{street_name} #{street_nbr}"
    end

    # A building number with a staircase letter and apartment number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFI.street_nbr #=> "1 a 6"
    def street_nbr
      FFaker.numerify(fetch_sample(STREET_NBR_FORMATS))
    end

    # A street address, postal code, city and country.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFI.full_address #=> "Urheilutie 0 b, 68447 Rauma, SUOMI"
    def full_address
      "#{street_address}, #{zip_code} #{city}, SUOMI"
    end

    # A country name in Finnish.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFI.random_country #=> "Azerbaidzan"
    def random_country
      fetch_sample(COUNTRIES)
    end
  end
end
