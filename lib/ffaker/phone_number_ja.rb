# frozen_string_literal: true

# sourse: https://www.soumu.go.jp/main_sosiki/joho_tsusin/top/tel_number/number_shitei.html#kotei-denwa

module FFaker
  # Generates Japanese phone numbers.
  module PhoneNumberJA
    extend ModuleUtils
    extend self

    JAPAN_PREFIX = '0'
    JAPAN_COUNTRY_CODE = '+81'

    ONE_DISIT_FORMAT = '%s #### ####'
    TWO_DISIT_FORMAT = '%s ### ####'
    THREE_DISIT_FORMAT = '%s ## ####'
    FOUR_DISIT_FORMAT = '%s # ####'

    MOBILE_PHONE_PREFIXES = %w[90 80 70].freeze
    IP_PHONE_PREFIX = '50'
    MOBILE_NUMBER_FORMAT = '%s #### ####'

    # A landline phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.home_phone_number #=> "04996 5 0485"
    def home_phone_number
      disit = rand(1..4)
      FFaker.numerify("#{JAPAN_PREFIX}#{home_phone_number_format(disit)}")
    end

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.mobile_phone_number #=> "090 2199 8808"
    def mobile_phone_number
      FFaker.numerify("#{JAPAN_PREFIX}#{mobile_phone_number_format}")
    end

    # A phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.phone_number #=> "06 7139 9106"
    def phone_number
      case rand(0..1)
      when 0 then home_phone_number
      when 1 then mobile_phone_number
      end
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.international_home_phone_number #=> "+81 3 8571 0900"
    def international_home_phone_number
      disit = rand(1..4)
      FFaker.numerify("#{JAPAN_COUNTRY_CODE} #{home_phone_number_format(disit)}")
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.international_mobile_phone_number #=> "+81 80 2293 4397"
    def international_mobile_phone_number
      FFaker.numerify("#{JAPAN_COUNTRY_CODE} #{mobile_phone_number_format}")
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.international_phone_number #=> "+81 27 745 4303"
    def international_phone_number
      case rand(0..1)
      when 0 then international_mobile_phone_number
      when 1 then international_home_phone_number
      end
    end

    # An area code with the given number of digits.
    #
    # @param disit [Integer, nil] Digits in the area code, from 1 to 4. Any other value gives nil.
    # @return [String, nil]
    # @example
    #   FFaker::PhoneNumberJA.home_phone_prefix(2) #=> "99"
    def home_phone_prefix(disit = nil)
      case disit
      when 1 then fetch_sample(ONE_DISIT_AREA_CODES)
      when 2 then fetch_sample(TWO_DISIT_AREA_CODES)
      when 3 then fetch_sample(THREE_DISIT_AREA_CODES)
      when 4 then fetch_sample(FOUR_DISIT_AREA_CODES)
      end
    end

    # A landline number pattern for an area code of the given length, with # in place of each digit.
    #
    # @param disit [Integer] Digits in the area code, from 1 to 4.
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.home_phone_number_format(2) #=> "23 ### ####"
    def home_phone_number_format(disit)
      prefix = home_phone_prefix(disit)
      select_home_phone_format(disit) % prefix
    end

    # A mobile network prefix.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.mobile_prefix #=> "90"
    def mobile_prefix
      fetch_sample(MOBILE_PHONE_PREFIXES)
    end

    # A mobile number pattern, with # in place of each digit.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberJA.mobile_phone_number_format #=> "90 #### ####"
    def mobile_phone_number_format
      prefix = mobile_prefix
      MOBILE_NUMBER_FORMAT % prefix
    end

    private

    def select_home_phone_format(disit)
      case disit
      when 1 then ONE_DISIT_FORMAT
      when 2 then TWO_DISIT_FORMAT
      when 3 then THREE_DISIT_FORMAT
      when 4 then FOUR_DISIT_FORMAT
      end
    end
  end
end
