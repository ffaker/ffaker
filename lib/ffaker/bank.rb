# frozen_string_literal: true

module FFaker
  module Bank
    extend ModuleUtils
    extend self

    COUNTRIES = IBAN_FORMATS.to_h { |format| [format[0, 2], format] }.freeze

    def iban(country_code: nil)
      return formatify_iban(fetch_sample(COUNTRIES.values)) unless country_code

      check_country_existence(country_code)
      formatify_iban(COUNTRIES[country_code.upcase])
    end

    def card_number
      FFaker.numerify('#### #### #### ####')
    end

    def card_expiry_date(year_range: 5, year_latest: -5, format: '%m/%y')
      FFaker::Time.date({ year_range: year_range, year_latest: year_latest }).strftime(format)
    end

    def card_type
      fetch_sample(CARD_TYPES)
    end

    def loan_interest_rate(min_rate = 1.5, max_rate = 15.0)
      fetch_sample(min_rate..max_rate).round(2)
    end

    def loan_term
      fetch_sample([12, 24, 36, 48, 60, 72, 84])
    end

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
