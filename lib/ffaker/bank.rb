# frozen_string_literal: true

module FFaker
  # Generates bank card details, IBANs and loan figures.
  module Bank
    extend ModuleUtils
    extend self

    COUNTRIES = IBAN_FORMATS.to_h { |format| [format[0, 2], format] }.freeze

    # An International Bank Account Number.
    #
    # @param country_code [String, nil] A two-letter country code, in any case. When nil, a random country is used.
    # @return [String]
    # @raise [ArgumentError] if the country code is not supported.
    # @example
    #   FFaker::Bank.iban                     #=> "TN6765903404868873493512"
    #   FFaker::Bank.iban(country_code: 'de') #=> "DE92290233190398003773"
    def iban(country_code: nil)
      return formatify_iban(fetch_sample(COUNTRIES.values)) unless country_code

      check_country_existence(country_code)
      formatify_iban(COUNTRIES[country_code.upcase])
    end

    # A random 16-digit card number in groups of four. It is not Luhn-valid.
    #
    # @return [String]
    # @example
    #   FFaker::Bank.card_number #=> "9795 5740 7142 4378"
    def card_number
      FFaker.numerify('#### #### #### ####')
    end

    # A card expiry date.
    #
    # @param year_range [Integer] Number of years the date can fall in.
    # @param year_latest [Integer] Years before now that the range ends; negative values reach into the future.
    # @param format [String] strftime format of the result.
    # @return [String]
    # @example
    #   FFaker::Bank.card_expiry_date                  #=> "05/30"
    #   FFaker::Bank.card_expiry_date(format: '%Y-%m') #=> "2028-07"
    def card_expiry_date(year_range: 5, year_latest: -5, format: '%m/%y')
      FFaker::Time.date({ year_range: year_range, year_latest: year_latest }).strftime(format)
    end

    # A card brand, such as "visa".
    #
    # @return [String]
    # @example
    #   FFaker::Bank.card_type #=> "american_express"
    def card_type
      fetch_sample(CARD_TYPES)
    end

    # An interest rate, rounded to two decimals.
    #
    # @param min_rate [Float] Lowest rate.
    # @param max_rate [Float] Highest rate.
    # @return [Float]
    # @example
    #   FFaker::Bank.loan_interest_rate #=> 8.65
    def loan_interest_rate(min_rate = 1.5, max_rate = 15.0)
      fetch_sample(min_rate..max_rate).round(2)
    end

    # A loan term in months, a multiple of 12 from 12 to 84.
    #
    # @return [Integer]
    # @example
    #   FFaker::Bank.loan_term #=> 48
    def loan_term
      fetch_sample([12, 24, 36, 48, 60, 72, 84])
    end

    # A loan amount.
    #
    # @param min_amount [Integer] Lowest amount.
    # @param max_amount [Integer] Highest amount.
    # @return [Integer]
    # @example
    #   FFaker::Bank.loan_amount #=> 62091
    def loan_amount(min_amount = 1_000, max_amount = 100_000)
      fetch_sample(min_amount..max_amount)
    end

    private

    def formatify_iban(code)
      FFaker.bothify(code).upcase
    end

    def check_country_existence(country_code)
      return if COUNTRIES.key?(country_code.upcase)

      raise ArgumentError, "Unexpected country code: '#{country_code}'"
    end
  end
end
