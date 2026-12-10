# frozen_string_literal: true

module FFaker
  # Generates Italian identification data.
  module IdentificationIT
    extend ModuleUtils
    extend self

    ETHNICITIES = [
      'Afroamericano', 'Asiatico/isolano del Pacifico', 'Caucasico', 'Ispanico', 'Nativo americano',
      'Multirazziale', 'Altro', 'Preferisco non rispondere'
    ].freeze
    GENDERS = %w[Maschio Femmina].freeze

    # A driver's license number.
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationIT.drivers_license #=> "U146322983A"
    def drivers_license
      FFaker::String.from_regexp(/U1[1-9]\d{7}[A-Z]/)
    end

    # A 20-digit number.
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationIT.ssn #=> "50123522290199969042"
    def ssn
      FFaker.numerify('####################')
    end

    # An ethnicity.
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationIT.ethnicity #=> "Asiatico/isolano del Pacifico"
    def ethnicity
      fetch_sample(ETHNICITIES)
    end

    # Either "Maschio" or "Femmina".
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationIT.gender #=> "Femmina"
    def gender
      fetch_sample(GENDERS)
    end
  end
end
