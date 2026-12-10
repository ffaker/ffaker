# frozen_string_literal: true

module FFaker
  # Generates currency codes, names and symbols.
  module Currency
    extend ModuleUtils
    extend self

    # An ISO 4217 currency code.
    #
    # @return [String]
    # @example
    #   FFaker::Currency.code #=> "GIP"
    def code
      fetch_sample(CURRENCY_CODE)
    end

    # A currency name.
    #
    # @return [String]
    # @example
    #   FFaker::Currency.name #=> "Kip"
    def name
      fetch_sample(CURRENCY_NAME)
    end

    # A currency symbol.
    #
    # @return [String]
    # @example
    #   FFaker::Currency.symbol #=> "¢"
    def symbol
      fetch_sample(CURRENCY_SYMBOL)
    end
  end
end
