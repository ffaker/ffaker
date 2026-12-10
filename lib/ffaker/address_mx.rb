# frozen_string_literal: true

module FFaker
  # Generates Mexican addresses.
  module AddressMX
    extend ModuleUtils
    extend self

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressMX.zip_code #=> "63525"
    def zip_code
      FFaker.numerify('#####')
    end

    # A five-digit postal code. Same as {#zip_code}.
    #
    # @return [String]
    # @example
    #   FFaker::AddressMX.postal_code #=> "73058"
    def postal_code
      FFaker.numerify('#####')
    end

    # A state name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressMX.state #=> "Baja California Sur"
    def state
      fetch_sample(STATE)
    end

    # The abbreviation of a state.
    #
    # @param st_name [String, nil] A state name to look up. When nil, a random state is picked.
    # @return [String]
    # @example
    #   FFaker::AddressMX.state_abbr            #=> "VER"
    #   FFaker::AddressMX.state_abbr('Jalisco') #=> "JAL"
    def state_abbr(st_name = nil)
      st_name ||= state
      STATE_ABBR[STATE.index(st_name)]
    end

    # A municipality in the given state.
    #
    # @param st_abbr [String, nil] A state abbreviation to use. When nil, a random state is picked.
    # @return [String]
    # @example
    #   FFaker::AddressMX.municipality        #=> "Xalisco"
    #   FFaker::AddressMX.municipality('JAL') #=> "San Juanito de Escobedo"
    def municipality(st_abbr = nil)
      st_abbr ||= state_abbr
      municipalities = Object.const_get("FFaker::AddressMX::#{st_abbr.upcase}")
      fetch_sample(municipalities)
    end
  end
end
