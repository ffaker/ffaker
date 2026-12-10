# frozen_string_literal: true

module FFaker
  # Generates job titles in Japanese.
  module JobJA
    extend ModuleUtils
    extend self

    # A title.
    #
    # @return [String]
    # @example
    #   FFaker::JobJA.title #=> "プロ野球選手"
    def title
      fetch_sample(JOB_NOUNS)
    end
  end
end
