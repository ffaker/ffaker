# frozen_string_literal: true

module FFaker
  # Generates Mexican phone numbers.
  module PhoneNumberMX
    extend ModuleUtils
    extend self

    # Generates a general phone number
    #  xx xxxx xxxx
    #
    # @example
    #   FFaker::PhoneNumberMX.home_work_phone_number #=> "82 0964 6582"
    def home_work_phone_number
      FFaker.numerify('## #### ####')
    end

    # Generates a mobile phone number
    # 044 xx xxxx xxxx
    #
    # @example
    #   FFaker::PhoneNumberMX.mobile_phone_number #=> "044 22 5834 6268"
    def mobile_phone_number
      FFaker.numerify('044 ## #### ####')
    end

    # generates mobile or home/work number
    #
    # @example
    #   FFaker::PhoneNumberMX.phone_number #=> "044 74 3931 2644"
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
    #   FFaker::PhoneNumberMX.country_code #=> "+52"
    def country_code
      '+52'
    end

    # A mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberMX.international_mobile_phone_number #=> "+52 1 82 4537 8882"
    def international_mobile_phone_number
      FFaker.numerify("#{country_code} 1 ## #### ####")
    end

    # A landline number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberMX.international_home_work_phone_number #=> "+52 41 6583 2157"
    def international_home_work_phone_number
      FFaker.numerify("#{country_code} ## #### ####")
    end

    # A landline or mobile number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberMX.international_phone_number #=> "+52 1 56 6419 3527"
    def international_phone_number
      case rand(0..1)
      when 0 then international_mobile_phone_number
      when 1 then international_home_work_phone_number
      end
    end

    # Generates a toll-free number
    #  01 800 xxx xxxx
    #
    # @example
    #   FFaker::PhoneNumberMX.toll_free_number #=> "01 800 956 3014"
    def toll_free_number
      FFaker.numerify('01 800 ### ####')
    end
  end
end
