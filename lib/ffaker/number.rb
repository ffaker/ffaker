# frozen_string_literal: true

module FFaker
  # Generates random integers and decimals.
  module Number
    extend ModuleUtils
    extend self

    # An integer with exactly the given number of digits.
    #
    # @param digits [Integer] Number of digits, at least 1.
    # @return [Integer]
    # @raise [ArgumentError] if digits is less than 1.
    # @example
    #   FFaker::Number.number            #=> 2
    #   FFaker::Number.number(digits: 3) #=> 417
    def number(digits: 1)
      FFaker.numerify(generate_pattern(digits)).to_i
    end

    # A decimal number.
    #
    # @param whole_digits [Integer] Digits before the decimal point.
    # @param fractional_digits [Integer] Digits after the decimal point.
    # @return [Float]
    # @example
    #   FFaker::Number.decimal #=> 2.2
    #   FFaker::Number.decimal(whole_digits: 2, fractional_digits: 3) #=> 26.718
    def decimal(whole_digits: 1, fractional_digits: 1)
      whole_part_pattern = generate_pattern(whole_digits)
      fractional_part_pattern = generate_pattern(fractional_digits).reverse
      FFaker.numerify("#{whole_part_pattern}.#{fractional_part_pattern}").to_f
    end

    # A number in a range. Integer bounds give an Integer and Float bounds give a Float.
    #
    # @param from [Numeric] Lowest value.
    # @param to [Numeric] Highest value.
    # @return [Integer, Float]
    # @example
    #   FFaker::Number.between                  #=> 1551.1696327015316
    #   FFaker::Number.between(from: 1, to: 10) #=> 1
    def between(from: 1.00, to: 5000.00)
      fetch_sample(from..to)
    end

    private

    def generate_pattern(digits)
      raise ArgumentError, 'Digits cannot be less than 1' if digits < 1

      "#{fetch_sample(1..9)}#{'#' * (digits - 1)}"
    end
  end
end
