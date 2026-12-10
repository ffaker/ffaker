# frozen_string_literal: true

module FFaker
  # Generates Taiwanese phone numbers.
  module PhoneNumberTW
    extend ModuleUtils
    extend self

    HOME_PHONE_PREFIXES = %w[02 03 04 05 06 07 08].freeze
    MOBILE_PHONE_PREFIX = '09'

    # A phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberTW.phone_number #=> "(05) 458-5127"
    def phone_number
      rand(0..1).zero? ? home_work_phone_number : mobile_phone_number
    end

    # A landline phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberTW.home_work_phone_number #=> "(03) 084-8129"
    def home_work_phone_number
      prefix = fetch_sample(HOME_PHONE_PREFIXES)
      case prefix
      when '02', '04'
        FFaker.numerify("(#{prefix}) ####-####")
      else
        FFaker.numerify("(#{prefix}) ###-####")
      end
    end

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberTW.mobile_phone_number #=> "0960-685-764"
    def mobile_phone_number
      FFaker.numerify("#{MOBILE_PHONE_PREFIX}##-###-###")
    end

    # The international calling code, "+886".
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberTW.contry_code #=> "+886"
    def contry_code
      '+886'
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberTW.international_mobile_phone_number #=> "+886-913-036-246"
    def international_mobile_phone_number
      number = mobile_phone_number
      number[0] = "#{contry_code}-"
      number
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberTW.international_home_work_phone_number #=> "+886-3-287-3447"
    def international_home_work_phone_number
      number = home_work_phone_number
      number[0..4] = "#{contry_code}-#{number[2]}-"
      number
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberTW.international_phone_number #=> "+886-901-166-397"
    def international_phone_number
      rand(0..1).zero? ? international_mobile_phone_number : international_home_work_phone_number
    end
  end
end
