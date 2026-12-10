# frozen_string_literal: true

module FFaker
  # Generates Swiss addresses with French canton names.
  module AddressCHFR
    include AddressCH

    extend ModuleUtils
    extend self

    # A canton name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressCHFR.canton #=> "Vaud"
    def canton
      fetch_sample(CANTON)
    end
  end
end
