# frozen_string_literal: true

module FFaker
  # Generates identification codes such as EAN barcodes and NPI numbers.
  module Code
    extend ModuleUtils
    extend self

    # A ten-digit US National Provider Identifier with a valid check digit.
    #
    # @param legacy [Boolean] Whether to restrict the number to the older, smaller range.
    # @return [String]
    # @example
    #   FFaker::Code.npi #=> "2828249435"
    def npi(legacy: false)
      max = legacy ? 299_999_999 : 999_999_999
      base_npi = rand(100_000_000..max).to_s
      base_npi + npi_check_digit(base_npi)
    end

    # A 13-digit EAN barcode number with a valid check digit.
    #
    # @return [String]
    # @example
    #   FFaker::Code.ean #=> "8286871149563"
    def ean
      ean = rand(100_000_000_000..999_999_999_999).to_s

      sum = 0
      ean.chars.each_with_index { |c, i| sum += c.to_i * (i.odd? ? 3 : 1) }

      nearest_multiple_of_ten = sum.round(-1)
      nearest_multiple_of_ten += 10 if nearest_multiple_of_ten < sum

      "#{ean}#{nearest_multiple_of_ten - sum}"
    end

    private

    def npi_check_digit(base_npi)
      summed_digits = base_npi.chars.each_with_index
                              .map { |n, i| (i.even? ? n.to_i * 2 : n).to_s }
                              .join.chars.sum(&:to_i)
      (10 - ((24 + summed_digits) % 10)).to_s[-1]
    end
  end
end
