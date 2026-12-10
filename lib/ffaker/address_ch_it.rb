# frozen_string_literal: true

module FFaker
  # Generates Swiss addresses with Italian canton names.
  module AddressCHIT
    include AddressCH

    extend ModuleUtils
    extend self

    # A canton name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressCHIT.canton #=> "Friburgo"
    def canton
      fetch_sample(CANTON)
    end
  end
end
