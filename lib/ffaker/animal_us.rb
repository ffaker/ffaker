# frozen_string_literal: true

module FFaker
  # Generates animal names in English.
  module AnimalUS
    extend ModuleUtils
    extend self

    # A common animal name.
    #
    # @return [String]
    # @example
    #   FFaker::AnimalUS.common_name #=> "Llama"
    def common_name
      fetch_sample(COMMON_NAMES)
    end
  end
end
