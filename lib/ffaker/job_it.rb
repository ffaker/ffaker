# frozen_string_literal: true

module FFaker
  # Generates job titles in Italian.
  module JobIT
    extend ModuleUtils
    extend self

    # A title.
    #
    # @return [String]
    # @example
    #   FFaker::JobIT.title #=> "Guida Usabilità Socio"
    def title
      "#{fetch_sample(JOB_PREFIX)} #{fetch_sample(JOB_ADJ)} #{fetch_sample(JOB_NOUN)}"
    end
  end
end
