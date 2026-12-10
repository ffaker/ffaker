# frozen_string_literal: true

module FFaker
  # Generates genders in Chinese.
  module GenderCN
    extend ModuleUtils
    extend self

    GENDERS = %w[男 女].freeze

    # A gender.
    #
    # @return [String]
    # @example
    #   FFaker::GenderCN.random #=> "女"
    def random
      fetch_sample(GENDERS)
    end

    alias maybe random
    alias sample random
  end
end
