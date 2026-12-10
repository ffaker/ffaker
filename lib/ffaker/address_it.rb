# frozen_string_literal: true

module FFaker
  # Generates Italian addresses.
  module AddressIT
    extend ModuleUtils
    extend self

    NUM = ['#', '##', '##', '###', '####', '#-##'].freeze
    SEP = [', ', ' '].freeze
    TYPE = %w[via viale piazza piazzale].freeze
    POSTAL_CODE_FORMATS = ['#####'].freeze

    # A building number, street type and street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIT.street_address #=> "56, viale Giovanna Santandrea"
    def street_address
      "#{FFaker.numerify(fetch_sample(NUM))}#{fetch_sample(SEP)}#{fetch_sample(TYPE)} #{FFaker::NameIT.name}"
    end

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIT.postal_code #=> "67290"
    def postal_code
      FFaker.numerify(fetch_sample(POSTAL_CODE_FORMATS))
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIT.city #=> "Oristano"
    def city
      fetch_sample(CITY)
    end

    # A street address, postal code and city.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIT.full_address #=> "1-41, via Marco Messineo, 54112 Brescia"
    def full_address
      %(#{street_address}#{fetch_sample(SEP)}#{postal_code} #{fetch_sample(CITY)})
    end

    # A region name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressIT.region #=> "Basilicata"
    def region
      fetch_sample(REGION)
    end
  end
end
