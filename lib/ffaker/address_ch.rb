# frozen_string_literal: true

module FFaker
  # Generates Swiss addresses.
  module AddressCH
    include FFaker::Address

    extend ModuleUtils
    extend self

    # A postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressCH.postal_code #=> "6554"
    def postal_code
      FFaker.numerify '####'
    end

    # A canton abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::AddressCH.canton_abbr #=> "VD"
    def canton_abbr
      fetch_sample(CANTON_ABBR)
    end
  end
end
