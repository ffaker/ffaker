# frozen_string_literal: true

module FFaker
  # Format for swedish numbers, from here
  # from http://sv.wikipedia.org/wiki/Telefonnummer
  #
  # All area codes are from this list
  # http://sv.wikipedia.org/wiki/Lista_%C3%B6ver_svenska_riktnummer
  #
  # - Length 9
  #   08-xxx xxx xx, 0xx-xxx xx xx, 0xxx-xx xx xx
  # - Length 8
  #   08-xxx xx xx, 0xx-xx xx xx, 0xxx-xxx xx
  # - Length 7
  #   08-xx xx xx, 0xx-xxx xx
  #
  module PhoneNumberSE
    extend ModuleUtils
    extend self

    PHONE_FORMAT_PREFIX_2 = ['%s-### ### ##',
                             '%s-### ## ##',
                             '%s-## ## ##'].freeze
    PHONE_FORMAT_PREFIX_3 = ['%s-### ## ##',
                             '%s-## ## ##',
                             '%s-## ###'].freeze
    PHONE_FORMAT_PREFIX_4 = ['%s-## ## ##',
                             '%s-### ##'].freeze
    MOBILE_PHONE_FORMAT = ['%s#-## ## ##', '%s#-######'].freeze
    COUNTRY_PREFIX = ['+46', '0046'].freeze
    MOBILE_PHONE_PREFIX = %w[70 72 73 76 74].freeze

    # A phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.phone_number #=> "0764-035473"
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
    #   FFaker::PhoneNumberSE.home_work_phone_number #=> "0480-726 90"
    def home_work_phone_number
      FFaker.numerify("0#{phone_number_format}")
    end

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.mobile_phone_number #=> "0707-814348"
    def mobile_phone_number
      FFaker.numerify("0#{mobile_phone_number_format}")
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.international_phone_number #=> "+46 (0)640-87 92 98"
    def international_phone_number
      case rand(0..1)
      when 0 then international_mobile_phone_number
      when 1 then international_home_work_phone_number
      end
    end

    # The international calling code, "+46".
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.country_prefix #=> "0046"
    def country_prefix
      fetch_sample(COUNTRY_PREFIX)
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.international_mobile_phone_number #=> "0046 (0)743-090128"
    def international_mobile_phone_number
      FFaker.numerify("#{country_prefix} (0)#{mobile_phone_number_format}")
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.international_home_work_phone_number #=> "0046 (0)922-80 60 02"
    def international_home_work_phone_number
      FFaker.numerify("#{country_prefix} (0)#{phone_number_format}")
    end

    # An area code, without the leading 0.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.area_prefix #=> "481"
    def area_prefix
      fetch_sample(PHONE_PREFIX)
    end

    # A landline number pattern, with # in place of each digit.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.phone_number_format #=> "651-### ##"
    def phone_number_format
      prefix = area_prefix
      case prefix.length
      when 1 then fetch_sample(PHONE_FORMAT_PREFIX_2)
      when 2 then fetch_sample(PHONE_FORMAT_PREFIX_3)
      when 3 then fetch_sample(PHONE_FORMAT_PREFIX_4)
      end % prefix
    end

    # A mobile network prefix.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.mobile_prefix #=> "76"
    def mobile_prefix
      fetch_sample(MOBILE_PHONE_PREFIX)
    end

    # A mobile number pattern, with # in place of each digit.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberSE.mobile_phone_number_format #=> "70#-## ## ##"
    def mobile_phone_number_format
      fetch_sample(MOBILE_PHONE_FORMAT) % mobile_prefix
    end
  end
end
