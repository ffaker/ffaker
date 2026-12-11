# frozen_string_literal: true

module FFaker
  # Based on information from http://en.wikipedia.org/wiki/Telephone_numbers_in_Australia
  module PhoneNumberAU
    extend ModuleUtils
    extend self

    # Mobile prefixes
    MOBILE_OPERATORS_PREFIX = %w[04 05].freeze

    # Home or Work Operator prefixes
    HOME_WORK_OPERATORS_PREFIX = %w[02 03 07 08].freeze

    OPERATORS_PREFIX = MOBILE_OPERATORS_PREFIX + HOME_WORK_OPERATORS_PREFIX

    # Return a prefix in MOBILE_OPERATORS_PREFIX
    # @see FFaker::PhoneNumberAU::MOBILE_OPERATORS_PREFIX
    #
    # @example
    #   FFaker::PhoneNumberAU.mobile_phone_prefix #=> "04"
    def mobile_phone_prefix
      fetch_sample(MOBILE_OPERATORS_PREFIX)
    end

    # Return a prefix in HOME_WORK_OPERATORS_PREFIX
    # @see FFaker::PhoneNumberAU::HOME_WORK_OPERATORS_PREFIX
    #
    # @example
    #   FFaker::PhoneNumberAU.home_work_phone_prefix #=> "07"
    def home_work_phone_prefix
      fetch_sample(HOME_WORK_OPERATORS_PREFIX)
    end

    # A landline or mobile prefix.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberAU.phone_prefix #=> "02"
    def phone_prefix
      fetch_sample(OPERATORS_PREFIX)
    end

    # Generates a general phone number
    #  (0x) xxxx xxxx
    #
    # @example
    #   FFaker::PhoneNumberAU.home_work_phone_number #=> "(03) 4191 3063"
    def home_work_phone_number
      FFaker.numerify("(#{home_work_phone_prefix}) #### ####")
    end

    # Generates a mobile phone number
    # 04xx xxx xxx
    #
    # @example
    #   FFaker::PhoneNumberAU.mobile_phone_number #=> "0511 495 074"
    def mobile_phone_number
      FFaker.numerify("#{mobile_phone_prefix}## ### ###")
    end

    # generates mobile or home/work number
    #
    # @example
    #   FFaker::PhoneNumberAU.phone_number #=> "0479 150 463"
    def phone_number
      case rand(0..1)
      when 0 then home_work_phone_number
      when 1 then mobile_phone_number
      end
    end

    # The international calling code, with a leading +.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberAU.country_code #=> "+61"
    def country_code
      '+61'
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberAU.international_mobile_phone_number #=> "+61 5 9669 0395"
    def international_mobile_phone_number
      FFaker.numerify("#{country_code} #{mobile_phone_prefix[1]} #### ####")
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberAU.international_home_work_phone_number #=> "+61 2 3964 5190"
    def international_home_work_phone_number
      FFaker.numerify("#{country_code} #{home_work_phone_prefix[1]} #### ####")
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberAU.international_phone_number #=> "+61 4 3794 4580"
    def international_phone_number
      case rand(0..1)
      when 0 then international_mobile_phone_number
      when 1 then international_home_work_phone_number
      end
    end
  end
end
