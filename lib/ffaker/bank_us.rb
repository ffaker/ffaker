# frozen_string_literal: true

module FFaker
  # Generates United States bank account and routing numbers.
  module BankUS
    extend ModuleUtils
    extend self

    ROUTING_NUMBER_PREFIXES = [*'00'..'12', *'21'..'32', *'61'..'72', '80'].freeze
    ROUTING_NUMBER_WEIGHTS = [7, 3, 9, 7, 3, 9, 7, 3].freeze
    private_constant :ROUTING_NUMBER_WEIGHTS

    # A bank account number.
    #
    # @param min_digits [Integer] Fewest digits.
    # @param max_digits [Integer] Most digits.
    # @return [String]
    # @example
    #   FFaker::BankUS.account_number #=> "9614615931"
    def account_number(min_digits: 9, max_digits: 17)
      FFaker.numerify('#' * rand(min_digits..max_digits))
    end

    # A nine-digit ABA routing number with a valid check digit.
    #
    # @return [String]
    # @example
    #   FFaker::BankUS.routing_number #=> "664751708"
    def routing_number
      first_two_digits = fetch_sample(ROUTING_NUMBER_PREFIXES)

      partial_routing_number = FFaker.numerify("#{first_two_digits}######")
      ninth_digit = generate_ninth_digit(partial_routing_number)

      "#{partial_routing_number}#{ninth_digit}"
    end

    private

    def generate_ninth_digit(num_string)
      # This leverages the `Modules 10, Straight Summation` used for routing_numbers
      # See http://www.sxlist.com/techref/ecommerce/bank/routingnumber/index.htm
      # for more details
      num_string.chars.zip(ROUTING_NUMBER_WEIGHTS).sum { |digit, weight| digit.to_i * weight } % 10
    end
  end
end
