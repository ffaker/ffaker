# frozen_string_literal: true

module FFaker
  # Generates animal names in Spanish.
  module AnimalES
    extend ModuleUtils
    extend self

    # A common animal name.
    #
    # @return [String]
    # @example
    #   FFaker::AnimalES.common_name #=> "Canguro"
    def common_name
      fetch_sample(COMMON_NAMES)
    end
  end
end
