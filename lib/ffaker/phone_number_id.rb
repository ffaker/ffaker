# frozen_string_literal: true

module FFaker
  # Generates Indonesian phone numbers.
  module PhoneNumberID
    extend ModuleUtils
    extend self

    COUNTRY_CODE = '+62'

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberID.mobile_phone_number #=> "0884-64139508"
    def mobile_phone_number
      "#{fetch_sample(MOBILE_PHONE_PREFIXES)}-#{FFaker.numerify('########')}"
    end

    # A landline phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberID.home_phone_number #=> "0757-8185266"
    def home_phone_number
      digit_nums = '#' * rand(7..8)

      "#{fetch_sample(HOME_PHONE_PREFIXES)}-#{FFaker.numerify(digit_nums)}"
    end

    # A phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberID.phone_number #=> "0819-48576682"
    def phone_number
      rand(0..1).zero? ? home_phone_number : mobile_phone_number
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberID.international_mobile_phone_number #=> "+62898-32934305"
    def international_mobile_phone_number
      mobile_phone_number.sub('0', COUNTRY_CODE)
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberID.international_home_phone_number #=> "+62736-03966497"
    def international_home_phone_number
      home_phone_number.sub('0', COUNTRY_CODE)
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberID.international_phone_number #=> "+62352-25034183"
    def international_phone_number
      phone_number.sub('0', COUNTRY_CODE)
    end
  end
end
