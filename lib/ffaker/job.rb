# frozen_string_literal: true

module FFaker
  # Generates English job titles.
  module Job
    extend ModuleUtils
    extend self

    # A job title.
    #
    # @return [String]
    # @example
    #   FFaker::Job.title #=> "Direct Marketing Architect"
    def title
      "#{fetch_sample(JOB_PREFIX)} #{fetch_sample(JOB_ADJ)} #{fetch_sample(JOB_NOUN)}"
    end
  end
end
