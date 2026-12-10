# frozen_string_literal: true

module FFaker
  # Generates job titles in Korean.
  module JobKR
    extend ModuleUtils
    extend self

    # A title.
    #
    # @return [String]
    # @example
    #   FFaker::JobKR.title #=> "석재 부설원"
    def title
      fetch_sample(JOB_NOUNS)
    end
  end
end
