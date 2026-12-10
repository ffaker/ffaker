# frozen_string_literal: true

module FFaker
  # Generates Dutch phone numbers.
  module PhoneNumberNL
    extend ModuleUtils
    extend self

    COUNTRY_CODE = '+31'
    AREA_CODE_PREFIX = '0'
    PHONE_NUMBER = {
      2 => ['#######', '### ####', '#### ###'],
      3 => ['######', '#### ##', '## ## ##']
    }.freeze
    MOBILE_PHONE_NUMBER = ['########', ' ## ## ## ##', ' ### ### ##', ' #### ####'].freeze

    # A phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberNL.phone_number #=> "0418-60 02 54"
    def phone_number
      return home_work_phone_number if rand(0..1).zero?

      mobile_phone_number
    end

    # A landline phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberNL.home_work_phone_number #=> "0411-6108 21"
    def home_work_phone_number
      area = fetch_sample(AREA_CODES)
      FFaker.numerify "#{AREA_CODE_PREFIX}#{area}-#{fetch_sample(PHONE_NUMBER[area.size])}"
    end

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberNL.mobile_phone_number #=> "06 8649 9180"
    def mobile_phone_number
      FFaker.numerify "#{AREA_CODE_PREFIX}6#{fetch_sample(MOBILE_PHONE_NUMBER)}"
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberNL.international_phone_number #=> "+31 6 82 22 73 89"
    def international_phone_number
      return international_mobile_phone_number if rand(0..1).zero?

      international_home_work_phone_number
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberNL.international_home_work_phone_number #=> "+31 252-987401"
    def international_home_work_phone_number
      area = fetch_sample(AREA_CODES)
      FFaker.numerify("#{COUNTRY_CODE} #{area}-#{fetch_sample(PHONE_NUMBER[area.size])}")
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberNL.international_mobile_phone_number #=> "+31 685844540"
    def international_mobile_phone_number
      FFaker.numerify("#{COUNTRY_CODE} 6#{fetch_sample(MOBILE_PHONE_NUMBER)}")
    end
  end
end
