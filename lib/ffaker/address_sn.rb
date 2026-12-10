# frozen_string_literal: true

module FFaker
  # Generates Senegalese administrative divisions.
  module AddressSN
    include FFaker::Address

    extend ModuleUtils
    extend self

    # A region name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSN.region #=> "louga"
    def region
      fetch_sample(REGIONS)
    end

    # A department name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSN.departement #=> "Bakel"
    def departement
      fetch_sample(DEPARTEMENTS)
    end

    # An arrondissement name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressSN.arrondissement #=> "Malika"
    def arrondissement
      fetch_sample(ARRONDISSEMENTS)
    end
  end
end
