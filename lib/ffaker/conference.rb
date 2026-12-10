# frozen_string_literal: true

module FFaker
  # Generates conference names.
  module Conference
    extend ModuleUtils
    extend self

    # A conference name.
    #
    # @return [String]
    # @example
    #   FFaker::Conference.name #=> "Oxford Latin American Studies Conference"
    def name
      fetch_sample(CONFERENCE_LIST)
    end
  end
end
