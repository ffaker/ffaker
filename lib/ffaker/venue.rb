# frozen_string_literal: true

module FFaker
  # Generates venue names.
  module Venue
    extend ModuleUtils
    extend self

    # A venue name.
    #
    # @return [String]
    # @example
    #   FFaker::Venue.name #=> "Oficina de Convenciones y Visitantes de Acapulco"
    def name
      fetch_sample(VENUE_LIST)
    end
  end
end
