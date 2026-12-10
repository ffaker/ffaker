# frozen_string_literal: true

module FFaker
  # Generates Danish phone numbers.
  module PhoneNumberDA
    extend ModuleUtils
    extend self

    # Generates a general phone number
    #  xxxxxxxx
    #
    def home_work_phone_number
      phone_number
    end

    # Generates a mobile phone number
    # xxxxxxxxx
    #
    def mobile_phone_number
      phone_number
    end

    # generates mobile or home/work number
    def phone_number
      FFaker.numerify('########')
    end

    # The international calling code, with a leading +.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDA.country_code #=> "+45"
    def country_code
      '+45'
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDA.international_mobile_phone_number #=> "+45 31984651"
    def international_mobile_phone_number
      international_phone_number
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDA.international_home_work_phone_number #=> "+45 74506045"
    def international_home_work_phone_number
      international_phone_number
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDA.international_phone_number #=> "+45 16786460"
    def international_phone_number
      "#{country_code} #{phone_number}"
    end
  end
end
