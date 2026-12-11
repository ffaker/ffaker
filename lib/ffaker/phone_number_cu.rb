# frozen_string_literal: true

module FFaker
  # Based on information from http://en.wikipedia.org/wiki/Telephone_numbers_in_Cuba
  module PhoneNumberCU
    extend ModuleUtils
    extend self

    # Mobile prefixes
    MOBILE_OPERATORS_PREFIX = %w[05].freeze

    # Home or Work Operator prefixes
    HOME_WORK_OPERATORS_PREFIX = %w[
      021 022 023 024 031 032 033 041 042 043 045 046 047 048 07
    ].freeze

    OPERATORS_PREFIX = MOBILE_OPERATORS_PREFIX + HOME_WORK_OPERATORS_PREFIX

    # Return a prefix in MOBILE_OPERATORS_PREFIX
    # @see FFaker::PhoneNumberCU::MOBILE_OPERATORS_PREFIX
    #
    # @example
    #   FFaker::PhoneNumberCU.mobile_phone_prefix #=> "05"
    def mobile_phone_prefix
      fetch_sample(MOBILE_OPERATORS_PREFIX)
    end

    # Return a prefix in HOME_WORK_OPERATORS_PREFIX
    # @see FFaker::PhoneNumberCU::HOME_WORK_OPERATORS_PREFIX
    #
    # @example
    #   FFaker::PhoneNumberCU.home_work_phone_prefix #=> "024"
    def home_work_phone_prefix
      fetch_sample(HOME_WORK_OPERATORS_PREFIX)
    end

    # A landline or mobile prefix.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCU.phone_prefix #=> "033"
    def phone_prefix
      fetch_sample(OPERATORS_PREFIX)
    end

    # Generates a general phone number
    # (0x) xxx xxxx or (0xx) xx xxxx
    #
    # @example
    #   FFaker::PhoneNumberCU.home_work_phone_number #=> "(031) 12 6880"
    def home_work_phone_number
      phone_prefix = home_work_phone_prefix
      case phone_prefix.size
      when 2 then FFaker.numerify("(#{phone_prefix}) ### ####")
      when 3 then FFaker.numerify("(#{phone_prefix}) ## ####")
      end
    end

    # Generates a mobile phone number
    # 05 xxx xxxx
    #
    # @example
    #   FFaker::PhoneNumberCU.mobile_phone_number #=> "05 867 1020"
    def mobile_phone_number
      FFaker.numerify("#{mobile_phone_prefix} ### ####")
    end

    # Generates general number
    #
    # @example
    #   FFaker::PhoneNumberCU.general_phone_number #=> "05 220 1141"
    def general_phone_number
      rand(0..1).zero? ? home_work_phone_number : mobile_phone_number
    end

    # Country Code is E.164 Country Code
    #
    # @example
    #   FFaker::PhoneNumberCU.country_code #=> "53"
    def country_code
      e164_country_code
    end

    # International formats
    #
    # @example
    #   FFaker::PhoneNumberCU.international_country_code #=> "0053"
    def international_country_code
      rand(0..1).zero? ? "00#{country_code}" : "+#{country_code}"
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCU.international_mobile_phone_number #=> "00535 337 4667"
    def international_mobile_phone_number
      FFaker.numerify("#{international_country_code}#{mobile_phone_prefix[1]} ### ####")
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCU.international_home_work_phone_number #=> "+5321 95 5055"
    def international_home_work_phone_number
      phone_prefix = home_work_phone_prefix
      case phone_prefix.size
      when 2 then FFaker.numerify("#{international_country_code}#{phone_prefix[1]} ### ####")
      when 3 then FFaker.numerify("#{international_country_code}#{phone_prefix[1, 2]} ## ####")
      end
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCU.international_phone_number #=> "005323 51 1389"
    def international_phone_number
      rand(0..1).zero? ? international_mobile_phone_number : international_home_work_phone_number
    end

    # E.164 formats
    # Based on information from http://en.wikipedia.org/wiki/E.164
    #
    # @example
    #   FFaker::PhoneNumberCU.e164_country_code #=> "53"
    def e164_country_code
      '53'
    end

    # A mobile number in E.164 format, without the leading +.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCU.e164_mobile_phone_number #=> "5354669008"
    def e164_mobile_phone_number
      FFaker.numerify("#{country_code}#{mobile_phone_prefix[1]}#######")
    end

    # A landline number in E.164 format, without the leading +.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCU.e164_home_work_phone_number #=> "5342684553"
    def e164_home_work_phone_number
      phone_prefix = home_work_phone_prefix
      case phone_prefix.size
      when 2 then FFaker.numerify("#{e164_country_code}#{phone_prefix[1]}#######")
      when 3 then FFaker.numerify("#{e164_country_code}#{phone_prefix[1, 2]}######")
      end
    end

    # A landline or mobile number in E.164 format, without the leading +.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCU.e164_phone_number #=> "5343826921"
    def e164_phone_number
      rand(0..1).zero? ? e164_mobile_phone_number : e164_home_work_phone_number
    end

    # Generates phone number
    #
    # @example
    #   FFaker::PhoneNumberCU.phone_number #=> "5354991076"
    def phone_number
      case rand(0..2)
      when 0 then general_phone_number
      when 1 then international_phone_number
      when 2 then e164_phone_number
      end
    end
  end
end
