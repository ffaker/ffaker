# frozen_string_literal: true

module FFaker
  # Generates Russian addresses.
  module AddressRU
    include FFaker::Address

    extend ModuleUtils
    extend self

    POSTAL_CODE_FORMAT = ['######'].freeze
    STREET_NBR_FORMATS = %w[## # ###].freeze

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressRU.city #=> "Саранск"
    def city
      fetch_sample(CITY)
    end

    # A federal subject name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressRU.province #=> "Карелия"
    def province
      fetch_sample(PROVINCE)
    end

    # A six-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressRU.zip_code #=> "268224"
    def zip_code
      FFaker.numerify(POSTAL_CODE_FORMAT)
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressRU.street_name #=> "ул. Чкалова"
    def street_name
      fetch_sample(STREET)
    end

    # A street address.
    #
    # @return [String]
    # @example
    #   FFaker::AddressRU.street_address #=> "ул. Лесная, д. 0"
    def street_address
      "#{street_name}, д. #{street_number}"
    end

    # A building number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressRU.street_number #=> "92"
    def street_number
      FFaker.numerify(STREET_NBR_FORMATS)
    end
  end
end
