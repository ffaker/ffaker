# frozen_string_literal: true

module FFaker
  # Generates Swiss addresses with German canton names.
  module AddressCHDE
    include AddressCH

    extend ModuleUtils
    extend self

    # A canton name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressCHDE.canton #=> "Schwyz"
    def canton
      fetch_sample(CANTON)
    end
  end
end
