# frozen_string_literal: true

module FFaker
  # Generates Swiss phone numbers.
  module PhoneNumberCH
    extend ModuleUtils
    extend self

    COUNTRY_PREFIX = %w[+41 0041 0].freeze
    AREA_PREFIX = %w[21 22 24 26 27 31 32 33 34 41 43 44 51 52 56 58 61 62 71 81 91].freeze
    MOBILE_PREFIX = %w[74 75 76 77 78 79].freeze
    FREE_PHONE_PREFIX = %w[800].freeze
    SHARED_COST_PREFIX = %w[840 842 844 848].freeze
    PREMIUM_RATE_PREFIX = %w[900 901 906].freeze
    PHONE_NUMBER = ['#######', ' ### ## ##'].freeze

    # A phone number with the international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCH.phone_number #=> "0041798314290"
    def phone_number
      case rand(0..4)
      when 0 then home_work_phone_number
      when 1 then mobile_phone_number
      when 2 then free_phone_number
      when 3 then shared_cost_phone_number
      when 4 then premium_rate_phone_number
      end
    end

    # A landline phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCH.home_work_phone_number #=> "004124 464 90 81"
    def home_work_phone_number
      build_number(AREA_PREFIX)
    end

    # A mobile phone number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCH.mobile_phone_number #=> "+4178 075 42 05"
    def mobile_phone_number
      build_number(MOBILE_PREFIX)
    end

    # A toll-free 0800 number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCH.free_phone_number #=> "08006845738"
    def free_phone_number
      build_number(FREE_PHONE_PREFIX)
    end

    # A shared-cost 084x number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCH.shared_cost_phone_number #=> "08423348577"
    def shared_cost_phone_number
      build_number(SHARED_COST_PREFIX)
    end

    # A premium-rate 090x number.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumberCH.premium_rate_phone_number #=> "0041901 848 12 25"
    def premium_rate_phone_number
      build_number(PREMIUM_RATE_PREFIX)
    end

    private

    def build_number(prefixes)
      FFaker.numerify "#{fetch_sample(COUNTRY_PREFIX)}#{fetch_sample(prefixes)}#{fetch_sample(PHONE_NUMBER)}"
    end
  end
end
