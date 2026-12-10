# frozen_string_literal: true

module FFaker
  # Generates French addresses.
  module AddressFR
    include FFaker::Address

    extend ModuleUtils
    extend self

    NUM = ['#', '##', '##', '###', '####', '#-##'].freeze
    MOD = [' B', ' T', ' Q', ' BIS', ' TER', ' QUATER', '', '', '', ''].freeze
    SEP = [', ', ' '].freeze
    TYPE = %w[rue avenue av boulevard bd impasse].freeze
    POSTAL_CODE_FORMATS = ['#####', '97###', '2A###', '2B###'].freeze

    # A building number, street type and street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFR.street_address #=> "2071, boulevard Alain le Faure"
    def street_address
      <<~TEXT.chomp
        #{FFaker.numerify(fetch_sample(NUM))}#{fetch_sample(MOD)}#{fetch_sample(SEP)}#{fetch_sample(TYPE)} #{FFaker::NameFR.name}
      TEXT
    end

    # A postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFR.postal_code #=> "32291"
    def postal_code
      FFaker.numerify(fetch_sample(POSTAL_CODE_FORMATS))
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFR.city #=> "Échirolles"
    def city
      fetch_sample(CITY)
    end

    # A street address, postal code and city.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFR.full_address #=> "08 Q, bd Zacharie Fournier 55431 Anglet"
    def full_address
      %(#{street_address}#{fetch_sample(SEP)}#{postal_code} #{fetch_sample(CITY)})
    end

    # A region name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressFR.region #=> "Corse"
    def region
      fetch_sample(REGION)
    end
  end
end
