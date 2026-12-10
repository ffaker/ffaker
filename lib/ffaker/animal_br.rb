# frozen_string_literal: true

module FFaker
  # Generates animal names in Brazilian Portuguese.
  module AnimalBR
    extend ModuleUtils
    extend self

    # A common animal name.
    #
    # @return [String]
    # @example
    #   FFaker::AnimalBR.common_name #=> "Diabo da Tasmânia"
    def common_name
      fetch_sample(COMMON_NAMES)
    end
  end
end
