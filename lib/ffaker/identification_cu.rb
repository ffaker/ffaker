# frozen_string_literal: true

require 'date'

module FFaker
  # Generates Cuban identification numbers.
  module IdentificationCU
    extend ModuleUtils
    extend self

    # Generates a Cuban Carnet de Identidad (CI): 11 digits.
    #
    # Format per LookupTax Cuba Tax ID guide:
    #   1-6  Date of birth YYMMDD
    #   7    Century digit (9 = 19th, 0-5 = 20th, 6-8 = 21st)
    #   8-9  Sequential number (00-99)
    #   10   Gender digit (even = male, odd = female)
    #   11   Check digit
    #
    # No published weight-based checksum exists; integrity relies on a valid
    # birth date, so the date portion is always a real calendar date.
    # Birth dates are generated between 1900-01-01 and today, so the 19th
    # century digit (9) is never produced.
    #
    # @example
    #   FFaker::IdentificationCU.ci #=> "32011258486"
    def ci
      birth_date = fetch_sample(::Date.new(1900, 1, 1)..::Date.today)

      century = century_digit(birth_date.year)
      sequential = rand(0..99).to_s.rjust(2, '0')
      gender = rand(0..9)
      check = rand(0..9)

      "#{birth_date.strftime('%y%m%d')}#{century}#{sequential}#{gender}#{check}"
    end

    private

    def century_digit(year)
      year < 2000 ? rand(0..5) : rand(6..8)
    end
  end
end
