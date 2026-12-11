# frozen_string_literal: true

module FFaker
  # Generates British phone numbers.
  module PhoneNumberGB
    extend ModuleUtils
    extend self

    # Mobile prefixes are in the 071xx, 073xx, 074xx, 075xx, 07624, 077xx, 078xx and 079xx ranges
    #
    # @example
    #   FFaker::PhoneNumberGB.mobile_prefix        #=> "07560"
    #   FFaker::PhoneNumberGB.mobile_prefix(false) #=> "7725"
    def mobile_prefix(leading_zero = true)
      mobile_prefix = fetch_sample(%w[71 73 74 75 7624 77 78 79])
      mobile_prefix += FFaker.numerify('##') unless mobile_prefix.length == 4
      mobile_prefix = "0#{mobile_prefix}" if leading_zero
      mobile_prefix
    end

    # A geographic area code.
    #
    # @param leading_zero [Boolean] Whether to include the leading trunk 0.
    # @return [String]
    # @example
    #   FFaker::PhoneNumberGB.region_prefix #=> "01865"
    def region_prefix(leading_zero = true)
      # The region prefix affects the length and format of the subscriber number
      # so we just use a small subset of possible area codes here for simplicity
      # when generating the subscriber number.
      region_prefix = fetch_sample(%w[20 29 113 116 121 151 1382 1386 1865 1204 15396 16977])
      region_prefix = "0#{region_prefix}" if leading_zero
      region_prefix
    end

    # A landline or mobile number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberGB.phone_number #=> "01386 859953"
    def phone_number
      home_work_phone_number
    end

    # A mobile phone number.
    #
    # @param leading_zero [Boolean] Whether to include the leading trunk 0.
    # @return [String]
    # @example
    #   FFaker::PhoneNumberGB.mobile_phone_number #=> "07850 7465197"
    def mobile_phone_number(leading_zero = true)
      [mobile_prefix(leading_zero), FFaker.numerify('#######')].join(' ')
    end

    # A landline phone number.
    #
    # @param leading_zero [Boolean] Whether to include the leading trunk 0.
    # @return [String]
    # @example
    #   FFaker::PhoneNumberGB.home_work_phone_number #=> "01865 729684"
    def home_work_phone_number(leading_zero = true)
      region = region_prefix(leading_zero)

      [region, subscriber_number_for(region.delete_prefix('0'))].join(' ')
    end

    # The international calling code, with a leading +.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberGB.country_code #=> "+44"
    def country_code
      '+44'
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberGB.international_mobile_phone_number #=> "+44 7153 8704980"
    def international_mobile_phone_number
      [country_code, mobile_phone_number(false)].join(' ')
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberGB.international_home_work_phone_number #=> "+44 16977 40120"
    def international_home_work_phone_number
      [country_code, home_work_phone_number(false)].join(' ')
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberGB.international_phone_number #=> "+44 116 074 9927"
    def international_phone_number
      international_home_work_phone_number
    end

    private

    def subscriber_number_for(region)
      case region
      when '20' then "#{fetch_sample(%w[3 4 7 8])}#{FFaker.numerify('### ####')}"
      when '29' then "2#{FFaker.numerify('### ####')}"
      when '113', '116', '121', '151' then "#{FFaker::Random.rand(0..4)}#{FFaker.numerify('## ####')}"
      when '1382', '1386', '1865', '1204' then FFaker.numerify('######')
      when '15396', '16977' then FFaker.numerify('#####')
      else raise "Unexpected region prefix #{region}"
      end
    end
  end
end
