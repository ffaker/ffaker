# frozen_string_literal: true

module FFaker
  module PhoneNumberGB
    extend ModuleUtils
    extend self

    # Mobile prefixes are in the 071xx, 073xx, 074xx, 075xx, 07624, 077xx, 078xx and 079xx ranges
    def mobile_prefix(leading_zero = true)
      mobile_prefix = fetch_sample(%w[71 73 74 75 7624 77 78 79])
      mobile_prefix += FFaker.numerify('##') unless mobile_prefix.length == 4
      mobile_prefix = "0#{mobile_prefix}" if leading_zero
      mobile_prefix
    end

    def region_prefix(leading_zero = true)
      # The region prefix affects the length and format of the subscriber number
      # so we just use a small subset of possible area codes here for simplicity
      # when generating the subscriber number.
      region_prefix = fetch_sample(%w[20 29 113 116 121 151 1382 1386 1865 1204 15396 16977])
      region_prefix = "0#{region_prefix}" if leading_zero
      region_prefix
    end

    def phone_number
      home_work_phone_number
    end

    def mobile_phone_number(leading_zero = true)
      [mobile_prefix(leading_zero), FFaker.numerify('#######')].join(' ')
    end

    def home_work_phone_number(leading_zero = true)
      region = region_prefix(leading_zero)

      [region, subscriber_number_for(region.delete_prefix('0'))].join(' ')
    end

    def country_code
      '+44'
    end

    def international_mobile_phone_number
      [country_code, mobile_phone_number(false)].join(' ')
    end

    def international_home_work_phone_number
      [country_code, home_work_phone_number(false)].join(' ')
    end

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
