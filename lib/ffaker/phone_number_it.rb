# frozen_string_literal: true

module FFaker
  # Generates Italian phone numbers.
  module PhoneNumberIT
    extend ModuleUtils
    extend self

    COUNTRY_PREFIX = ['+39', '0039', '+39 ', '0039 '].freeze
    PHONE_NUMBER = ['######', '########'].freeze

    # A phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberIT.phone_number #=> "0039338 528048"
    def phone_number
      if rand(0..1) == 1
        home_phone_number
      else
        mobile_phone_number
      end
    end

    # A landline phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberIT.home_phone_number #=> "0039012223548991"
    def home_phone_number
      number HOME_PHONE_PREFIXES
    end

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberIT.mobile_phone_number #=> "0039346145900"
    def mobile_phone_number
      number MOBILE_PHONE_PREFIXES
    end

    private

    def number(prefixes)
      pattern = [
        fetch_sample(COUNTRY_PREFIX),
        fetch_sample(prefixes),
        random_space,
        fetch_sample(PHONE_NUMBER)
      ].join

      FFaker.numerify(pattern)
    end

    def random_space
      rand(0..1) == 1 ? ' ' : ''
    end
  end
end
