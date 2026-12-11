# frozen_string_literal: true

module FFaker
  # Inspirations:
  # TERYT registry, available at: http://www.stat.gov.pl/broker/access/index.jspa
  module AddressPL
    extend ModuleUtils
    extend self

    STREET_PREFIXES = %w[al. ul.].freeze
    SQUARE_PREFIXES = %w[bulwar pasaż plac skwer zaułek].freeze

    # Full Polish address with country name in French (according to Universal Postal Union).
    #
    # @example
    #   FFaker::AddressPL.full_address             #=> "bulwar Wileński 161 21-543 Wrocław"
    #   FFaker::AddressPL.full_address(true, true) #=> "plac im. Więźniów Oświęcimia 70/117 77-150 Olsztyn POLOGNE"
    def full_address(include_country = false, include_secondary = false)
      address = "#{street_address(include_secondary)} #{postal_code} #{city}"
      address = "#{address} POLOGNE" if include_country
      address
    end

    # A street name followed by a building number.
    #
    # @param include_secondary [Boolean] Whether to append an apartment number.
    # @return [String]
    # @example
    #   FFaker::AddressPL.street_address       #=> "al. Europejska 176"
    #   FFaker::AddressPL.street_address(true) #=> "skwer Armstronga 58 m. 88"
    def street_address(include_secondary = false)
      address = "#{street_name} #{building_number}"
      address = "#{address}#{secondary_number}" if include_secondary
      address
    end

    # A street, avenue or square name with its prefix.
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.street_name #=> "ul. Mikołowska"
    def street_name
      fetch_sample([street, square])
    end

    # A street or avenue name with its prefix.
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.street #=> "ul. Morenowa"
    def street
      "#{street_prefix} #{fetch_sample(STREET)}"
    end

    # A square name with its prefix.
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.square #=> "pasaż Bolesława Wstydliwego"
    def square
      "#{square_prefix} #{fetch_sample(SQUARE)}"
    end

    # A voivodeship is an administrative area in Poland - a Polish equivalent of state.
    #
    # @example
    #   FFaker::AddressPL.voivodeship #=> "opolskie"
    def voivodeship
      fetch_sample(VOIVODESHIP)
    end

    alias state voivodeship
    alias province voivodeship

    # A voivodeship (province) abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.voivodeship_abbr #=> "LU"
    def voivodeship_abbr
      fetch_sample(VOIVODESHIP_ABBR)
    end

    # The capital city of a voivodeship.
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.voivodeship_capital_city #=> "Lublin"
    def voivodeship_capital_city
      fetch_sample(VOIVODESHIP_CAPITAL_CITY)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.city #=> "Mogielnica"
    def city
      fetch_sample(CITY)
    end

    # @example
    #   FFaker::AddressPL.building_number #=> 158
    def building_number # :nodoc:
      rand(1..199)
    end

    # @example
    #   FFaker::AddressPL.secondary_number #=> "/171"
    def secondary_number # :nodoc:
      case rand(0..1)
      when 0 then " m. #{building_number}"
      when 1 then "/#{building_number}"
      end
    end

    # A postal code in the form "12-345".
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.zip_code #=> "06-554"
    def zip_code
      FFaker.numerify('##-###')
    end

    alias postal_code zip_code

    # A street prefix, such as "ul." or "al.".
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.street_prefix #=> "al."
    def street_prefix
      fetch_sample(STREET_PREFIXES)
    end

    # A square prefix, such as "pl." or "skwer".
    #
    # @return [String]
    # @example
    #   FFaker::AddressPL.square_prefix #=> "zaułek"
    def square_prefix
      fetch_sample(SQUARE_PREFIXES)
    end
  end
end
