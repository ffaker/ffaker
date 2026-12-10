# frozen_string_literal: true

module FFaker
  # List of countries from http://sv.wikipedia.org/wiki/V%C3%A4rldens_l%C3%A4nder#Lista_.C3.B6ver_l.C3.A4nder
  # The streetnames are all the roads in Stockholm that contains "väg" or "gata"
  # List of cities are from http://sv.wikipedia.org/wiki/Sveriges_kommuner
  module AddressSE
    include FFaker::Address

    extend ModuleUtils
    extend self

    ZIP_FORMATS = ['#####', '## ###'].freeze
    STREET_NBR_FORMATS = ['##', '#', '#a', '#b', '###'].freeze

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSE.zip_code #=> "71 812"
    def zip_code
      FFaker.numerify(fetch_sample(ZIP_FORMATS))
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSE.city #=> "Säter"
    def city
      fetch_sample(CITY)
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSE.street_name #=> "Pärkspelsvägen"
    def street_name
      fetch_sample(STREET)
    end

    # A street address.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSE.street_address #=> "Gillögagatan 7"
    def street_address
      "#{street_name} #{street_nbr}"
    end

    # A building number, sometimes with a letter.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSE.street_nbr #=> "8"
    def street_nbr
      FFaker.numerify(fetch_sample(STREET_NBR_FORMATS))
    end

    # A street address, postal code, city and country.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSE.full_address #=> "Magnebergsvägen 35, 05277 Åhus, SVERIGE"
    def full_address
      "#{street_address}, #{zip_code} #{city}, SVERIGE"
    end

    # A country name in Swedish.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSE.random_country #=> "Vojvodina"
    def random_country
      fetch_sample(COUNTRIES)
    end
  end
end
