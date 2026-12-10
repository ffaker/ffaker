# frozen_string_literal: true

module FFaker
  # Generates United States addresses.
  module AddressUS
    include FFaker::Address

    extend ModuleUtils
    extend self

    ZIP_FORMATS = ['#####', '#####-####'].freeze
    CONTINENTAL_STATE = (STATE - %w[Hawaii Alaska])
    CONTINENTAL_STATE_ABBR = (STATE_ABBR - %w[HI AK])

    # A five-digit ZIP code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUS.zip_code #=> "70505"
    def zip_code
      FFaker.numerify(fetch_sample(ZIP_FORMATS))
    end

    # A state name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUS.state #=> "Arizona"
    def state
      fetch_sample(STATE)
    end

    # The two-letter abbreviation of a state.
    #
    # @param st_name [String, nil] A state name to look up, in any case. When nil, a random state is picked.
    # @return [String]
    # @example
    #   FFaker::AddressUS.state_abbr             #=> "VA"
    #   FFaker::AddressUS.state_abbr('new york') #=> "NY"
    def state_abbr(st_name = nil)
      return find_abbr(state) unless st_name

      st_name = capitalize_all_words(st_name)
      check_state_existence(st_name)
      find_abbr(st_name)
    end

    # The abbreviation of a state or territory.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUS.state_and_territories_abbr #=> "VT"
    def state_and_territories_abbr
      fetch_sample(STATE_AND_TERRITORIES_ABBR)
    end

    # The name of one of the 48 contiguous states.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUS.continental_state #=> "North Dakota"
    def continental_state
      fetch_sample(CONTINENTAL_STATE)
    end

    # The abbreviation of one of the 48 contiguous states.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUS.continental_state_abbr #=> "NY"
    def continental_state_abbr
      fetch_sample(CONTINENTAL_STATE_ABBR)
    end

    private

    def check_state_existence(state_name)
      return if STATE.include?(state_name)

      raise ArgumentError, "Unexpected state name: '#{state_name}'"
    end

    def find_abbr(state)
      STATE_ABBR[STATE.index(state)]
    end

    def capitalize_all_words(string)
      string.split.map(&:capitalize).join(' ')
    end
  end
end
