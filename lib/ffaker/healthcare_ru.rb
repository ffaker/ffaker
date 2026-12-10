# frozen_string_literal: true

module FFaker
  # Generates Russian healthcare terms.
  module HealthcareRU
    extend ModuleUtils
    extend self

    # A medical specialty.
    #
    # @return [String]
    # @example
    #   FFaker::HealthcareRU.doctor_specialization #=> "Судебно-медицинский эксперт"
    def doctor_specialization
      fetch_sample(DOCTOR_SPECIALIZATION)
    end
  end
end
