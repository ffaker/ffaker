# frozen_string_literal: true

module FFaker
  # Generates job titles in French.
  module JobFR
    extend ModuleUtils
    extend self

    JOB_ADJECTIVES = %w[general adjoint associé].freeze

    # A title.
    #
    # @return [String]
    # @example
    #   FFaker::JobFR.title #=> "superviseur adjoint de la protection civile"
    def title
      if rand(0..1).zero?
        "#{fetch_sample(JOB_PREFIXES)} #{fetch_sample(JOB_ADJECTIVES)} #{fetch_sample(JOB_NOUNS)}"
      else
        "#{fetch_sample(JOB_PREFIXES)} #{fetch_sample(JOB_NOUNS)}"
      end
    end
  end
end
