# frozen_string_literal: true

require 'date'

module FFaker
  # Generates Polish identification numbers.
  module IdentificationPL
    extend ModuleUtils
    extend self

    PESEL_WEIGHTS = [9, 7, 3, 1, 9, 7, 3, 1, 9, 7].freeze
    IDENTITY_CARD_WEIGHTS = [7, 3, 1, 7, 3, 1, 7, 3].freeze
    private_constant :PESEL_WEIGHTS, :IDENTITY_CARD_WEIGHTS

    # Polish national identification number
    # https://en.wikipedia.org/wiki/PESEL
    #
    # @example
    #   FFaker::IdentificationPL.pesel #=> "48903004512"
    def pesel
      date = generate_valid_pesel_date
      birthdate = pesel_birthdate(date)
      serial_number = FFaker.numerify('####')
      checksum = pesel_checksum(birthdate, serial_number)
      "#{birthdate}#{serial_number}#{checksum}"
    end

    # Polish identity card number
    # https://en.wikipedia.org/wiki/Polish_identity_card
    #
    # @example
    #   FFaker::IdentificationPL.identity_card #=> "OQZ705650"
    def identity_card
      letter_part = FFaker.letterify('???').upcase
      number_part = FFaker.numerify('#####')
      checksum = identity_card_checksum(letter_part, number_part)
      "#{letter_part}#{checksum}#{number_part}"
    end

    alias id identity_card

    # Polish driver's licence number
    # https://en.wikipedia.org/wiki/Driving_licence_in_Poland
    #
    # @example
    #   FFaker::IdentificationPL.drivers_license #=> "44637/87/9657"
    def drivers_license
      FFaker.numerify('#####/##/####')
    end

    private

    def generate_valid_pesel_date
      from = ::Date.new(1800, 1, 1)
      to = [::Date.today, ::Date.new(2299, 12, 31)].min
      fetch_sample(from..to)
    end

    def pesel_birthdate(date)
      century_differentiator = pesel_century_differentiator(date.year)

      year = date.strftime('%y')
      month = century_differentiator.zero? ? date.strftime('%m') : date.month + century_differentiator
      day = date.strftime('%d')

      "#{year}#{month}#{day}"
    end

    def pesel_century_differentiator(year)
      case year
      when 1800..1899 then 80
      when 2000..2099 then 20
      when 2100..2199 then 40
      when 2200..2299 then 60
      else 0
      end
    end

    def pesel_checksum(date, serial_number)
      weighted_sum("#{date}#{serial_number}".chars.map(&:to_i), PESEL_WEIGHTS) % 10
    end

    def identity_card_checksum(letter_part, number_part)
      letter_values = letter_part.codepoints.map { |codepoint| codepoint - 55 }
      weighted_sum(letter_values + number_part.chars.map(&:to_i), IDENTITY_CARD_WEIGHTS) % 10
    end

    def weighted_sum(values, weights)
      values.zip(weights).sum { |value, weight| value * weight }
    end
  end
end
