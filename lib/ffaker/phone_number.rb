# frozen_string_literal: true

module FFaker
  # Generates North American phone numbers.
  module PhoneNumber
    extend ModuleUtils
    extend self

    PHONE_NUMBER_STYLES = [
      '%<area>s-%<exchange>s-####',
      '%<area>s.%<exchange>s.####',
      '(%<area>s)%<exchange>s-####',
      '1-%<area>s-%<exchange>s-####'
    ].freeze
    PHONE_NUMBER_EXTENSIONS = [' x#####', ' x####', ' x###', '', ''].freeze
    IMEI_RBI_CODES = %w[01 10 30 33 35 44 45 49 50 51 52 53 54 86 91 98 99].freeze
    private_constant :PHONE_NUMBER_STYLES, :PHONE_NUMBER_EXTENSIONS, :IMEI_RBI_CODES

    # A phone number, sometimes with an extension.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumber.phone_number #=> "204.727.0817"
    def phone_number
      index = rand(0..19)
      number = format(PHONE_NUMBER_STYLES[index / 5], area: area_code, exchange: exchange_code)
      FFaker.numerify(number + PHONE_NUMBER_EXTENSIONS[index % 5])
    end

    # A three-digit area code.
    #
    # @return [Integer]
    # @example
    #   FFaker::PhoneNumber.area_code #=> 422
    def area_code
      # The North American Numbering Plan (NANP) does not permit the digits 0
      # and 1 as the leading digit of an area code.
      # https://en.wikipedia.org/wiki/List_of_North_American_Numbering_Plan_area_codes
      loop do
        rand_area_code = rand(201..999)
        return rand_area_code unless rand_area_code % 100 == 11
      end
    end

    # A three-digit exchange code.
    #
    # @return [Integer]
    # @example
    #   FFaker::PhoneNumber.exchange_code #=> 671
    def exchange_code
      # The North American Numbering Plan (NANP) does not permit the digits 0
      # and 1 as the leading digit of the exchange code.
      # https://en.wikipedia.org/wiki/North_American_Numbering_Plan#Numbering_system
      area_code
    end

    # A phone number in the form "123-456-7890".
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumber.short_phone_number #=> "856-226-9063"
    def short_phone_number
      FFaker.numerify("#{area_code}-#{exchange_code}-####")
    end

    # An international calling code.
    #
    # @return [String]
    # @example
    #   FFaker::PhoneNumber.phone_calling_code #=> "+599"
    def phone_calling_code
      fetch_sample(PHONE_CALLING_CODE)
    end

    # IMEI format: AA-BBBBBB-CCCCCC-D
    # (reporting body identifier, random digits, serial number, Luhn check digit)
    #
    # @example
    #   FFaker::PhoneNumber.imei          #=> "449073078095383"
    #   FFaker::PhoneNumber.imei(123_456) #=> "353019151234567"
    def imei(serial_number = nil)
      serial_number ||= rand(0...1_000_000)
      digits = fetch_sample(IMEI_RBI_CODES).chars.map(&:to_i)
      digits += Array.new(6) { fetch_sample((0..9).to_a) }
      digits += format('%06d', serial_number)[0, 6].chars.map(&:to_i)
      (digits << luhn_check_digit(digits)).join
    end

    private

    def luhn_check_digit(digits)
      sum = digits.reverse.each_with_index.sum do |digit, i|
        digit *= 2 if i.even?
        digit > 9 ? digit - 9 : digit
      end
      (10 - (sum % 10)) % 10
    end
  end
end
