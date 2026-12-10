# frozen_string_literal: true

module FFaker
  # Generates job titles in Vietnamese.
  module JobVN
    extend ModuleUtils
    extend self

    # A title.
    #
    # @return [String]
    # @example
    #   FFaker::JobVN.title #=> "người đua xe"
    def title
      fetch_sample(JOB_NOUNS)
    end
  end
end
