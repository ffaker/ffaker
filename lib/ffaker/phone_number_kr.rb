# frozen_string_literal: true

module FFaker
  # Generates South Korean phone numbers.
  module PhoneNumberKR
    extend ModuleUtils
    extend self

    HOME_PHONE_PREFIXES =
      %w[02 031 032 033 041 042 043 044 049 051 052 053 054 055 061 062 063 064].freeze
    MOBILE_PHONE_PREFIXES = %w[010 011 016 019].freeze

    # A phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberKR.phone_number #=> "011 5030 3710"
    def phone_number
      case rand(0..1)
      when 0 then home_work_phone_number
      when 1 then mobile_phone_number
      end
    end

    # A landline phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberKR.home_work_phone_number #=> "061 9696 0201"
    def home_work_phone_number
      FFaker.numerify("#{fetch_sample(HOME_PHONE_PREFIXES)} #### ####")
    end

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberKR.mobile_phone_number #=> "010 1771 8650"
    def mobile_phone_number
      FFaker.numerify("#{fetch_sample(MOBILE_PHONE_PREFIXES)} #### ####")
    end

    # The international calling code, "+82".
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberKR.contry_code #=> "+82"
    def contry_code
      '+82'
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberKR.international_mobile_phone_number #=> "+82 10 9697 7626"
    def international_mobile_phone_number
      number = mobile_phone_number
      number[0] = "#{contry_code} "
      number
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberKR.international_home_work_phone_number #=> "+82 32 7825 2043"
    def international_home_work_phone_number
      number = home_work_phone_number
      number[0] = "#{contry_code} "
      number
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberKR.international_phone_number #=> "+82 19 9399 6418"
    def international_phone_number
      case rand(0..1)
      when 0 then international_mobile_phone_number
      when 1 then international_home_work_phone_number
      end
    end
  end
end
