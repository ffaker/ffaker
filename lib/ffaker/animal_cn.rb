# frozen_string_literal: true

module FFaker
  # Generates animal names in Chinese.
  module AnimalCN
    extend ModuleUtils
    extend self

    # A common animal name.
    #
    # @return [String]
    # @example
    #   FFaker::AnimalCN.common_name #=> "鳗鱼"
    def common_name
      fetch_sample(COMMON_NAMES)
    end
  end
end
