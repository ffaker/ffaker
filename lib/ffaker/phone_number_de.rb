# frozen_string_literal: true

module FFaker
  # Generates German phone numbers.
  module PhoneNumberDE
    extend ModuleUtils
    extend self

    # Mobile prefixes are in the 015x, 016x, 017x ranges
    #
    # @example
    #   FFaker::PhoneNumberDE.mobile_prefix        #=> "0172"
    #   FFaker::PhoneNumberDE.mobile_prefix(false) #=> "179"
    def mobile_prefix(leading_zero = true)
      mobile_prefix = "1#{rand(5..7)}#{rand(0..9)}"
      mobile_prefix = "0#{mobile_prefix}" if leading_zero
      mobile_prefix
    end

    # Region prefixes are in range 02..09 with length of 3 to 5 digits
    #
    # @example
    #   FFaker::PhoneNumberDE.region_prefix        #=> "0860"
    #   FFaker::PhoneNumberDE.region_prefix(false) #=> "224"
    def region_prefix(leading_zero = true)
      region_prefix = rand(2..9).to_s + FFaker.numerify('#' * rand(1..3)).to_s
      region_prefix = "0#{region_prefix}" if leading_zero
      region_prefix
    end

    # A landline or mobile number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDE.phone_number #=> "09310 6211644"
    def phone_number
      home_work_phone_number
    end

    # A mobile phone number.
    #
    # @param leading_zero [Boolean] Whether to include the leading trunk 0.
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDE.mobile_phone_number #=> "0159 0195956"
    def mobile_phone_number(leading_zero = true)
      [mobile_prefix(leading_zero), FFaker.numerify('#######')].join(' ')
    end

    # A landline phone number.
    #
    # @param leading_zero [Boolean] Whether to include the leading trunk 0.
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDE.home_work_phone_number #=> "0932 8892224"
    def home_work_phone_number(leading_zero = true)
      [region_prefix(leading_zero), FFaker.numerify('#######')].join(' ')
    end

    # The international calling code, with a leading +.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDE.country_code #=> "+49"
    def country_code
      '+49'
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDE.international_mobile_phone_number #=> "+49 164 0004046"
    def international_mobile_phone_number
      [country_code, mobile_phone_number(false)].join(' ')
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDE.international_home_work_phone_number #=> "+49 67 6329604"
    def international_home_work_phone_number
      [country_code, home_work_phone_number(false)].join(' ')
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberDE.international_phone_number #=> "+49 873 4150047"
    def international_phone_number
      international_home_work_phone_number
    end
  end
end
