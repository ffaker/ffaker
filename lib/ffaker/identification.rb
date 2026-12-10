# frozen_string_literal: true

module FFaker
  # Generates United States identification data.
  module Identification
    extend ModuleUtils
    extend self

    ETHNICITIES = [
      'African American', 'Asian/Pacific Islander', 'Caucasian', 'Hispanic', 'Native American',
      'Multiracial', 'Other', 'Prefer not to respond'
    ].freeze
    GENDERS = %w[Male Female].freeze

    # A driver's license number.
    #
    # @return [String]
    # @example
    #   FFaker::Identification.drivers_license #=> "K040-329-15-252-8"
    def drivers_license
      FFaker.bothify('?###-###-##-###-#').upcase
    end

    # A Social Security number in the form "123-45-6789".
    #
    # @return [String]
    # @example
    #   FFaker::Identification.ssn #=> "281-57-7643"
    def ssn
      FFaker.numerify('###-##-####')
    end

    # An ethnicity.
    #
    # @return [String]
    # @example
    #   FFaker::Identification.ethnicity #=> "Multiracial"
    def ethnicity
      fetch_sample(ETHNICITIES)
    end

    # Either "Male" or "Female".
    #
    # @return [String]
    # @example
    #   FFaker::Identification.gender #=> "Female"
    def gender
      fetch_sample(GENDERS)
    end
  end
end
