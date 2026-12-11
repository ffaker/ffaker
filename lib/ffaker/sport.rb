# frozen_string_literal: true

module FFaker
  # Generates sport names.
  module Sport
    extend ModuleUtils
    extend self

    # @deprecated US sports name. Moved into {SportUS}
    # @example
    #   FFaker::Sport.name #=> "Sailing"
    def name
      warn '[name] is deprecated. For US sports please use the SportUS module'
      fetch_sample(NAMES)
    end
  end
end
