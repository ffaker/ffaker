# frozen_string_literal: true

module FFaker
  # Generates animal names.
  module Animal
    extend ModuleUtils
    extend self

    # @deprecated US animals name. Moved into {AnimalUS}
    # @example
    #   FFaker::Animal.common_name #=> "Weasel"
    def common_name
      warn '[common_name] is deprecated. For animal name in english please use the AnimalUS module'
      fetch_sample(COMMON_NAMES)
    end
  end
end
