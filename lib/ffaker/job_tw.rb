# frozen_string_literal: true

module FFaker
  # Generates job titles in Traditional Chinese.
  module JobTW
    extend ModuleUtils
    extend self

    # A title.
    #
    # @return [String]
    # @example
    #   FFaker::JobTW.title #=> "司法事務官"
    def title
      fetch_sample(JOB_NOUNS)
    end
  end
end
