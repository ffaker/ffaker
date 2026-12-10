# frozen_string_literal: true

module FFaker
  # Generates job titles in Brazilian Portuguese.
  module JobBR
    extend ModuleUtils
    extend self

    # A title.
    #
    # @return [String]
    # @example
    #   FFaker::JobBR.title #=> "Turismólogo"
    def title
      fetch_sample(JOB_NOUNS)
    end
  end
end
