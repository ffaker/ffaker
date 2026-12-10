# frozen_string_literal: true

module FFaker
  # Generates Ukrainian phone numbers.
  module PhoneNumberUA
    extend ModuleUtils
    extend self

    LOCAL_PREFIX = '0'
    COUNTRY_PREFIX = '+380 '
    PHONE_NUMBER = ' ###-####'

    # A phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberUA.phone_number #=> "047 482-7086"
    def phone_number
      rand(0..1).zero? ? home_phone_number : mobile_phone_number
    end

    # A landline phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberUA.home_phone_number #=> "049 385-3685"
    def home_phone_number
      local_number(HOME_PHONE_PREFIXES)
    end

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberUA.mobile_phone_number #=> "050 620-6619"
    def mobile_phone_number
      local_number(MOBILE_PHONE_PREFIXES)
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberUA.international_home_phone_number #=> "+380 32 153-2876"
    def international_home_phone_number
      international_number(HOME_PHONE_PREFIXES)
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberUA.international_mobile_phone_number #=> "+380 98 557-6927"
    def international_mobile_phone_number
      international_number(MOBILE_PHONE_PREFIXES)
    end

    private

    def local_number(prefixes)
      FFaker.numerify([LOCAL_PREFIX, fetch_sample(prefixes), PHONE_NUMBER].join)
    end

    def international_number(prefixes)
      FFaker.numerify([COUNTRY_PREFIX, fetch_sample(prefixes), PHONE_NUMBER].join)
    end
  end
end
