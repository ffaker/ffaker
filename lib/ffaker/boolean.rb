# frozen_string_literal: true

module FFaker
  # Generates random booleans.
  module Boolean
    extend ModuleUtils
    extend self

    # true or false, with equal chance.
    #
    # @return [Boolean]
    # @example
    #   FFaker::Boolean.maybe #=> true
    def maybe
      case rand(0..1)
      when 0 then true
      when 1 then false
      end
    end

    # true or false, with the given chance of true.
    #
    # @param true_ratio [Float] Probability of true, from 0.0 to 1.0.
    # @return [Boolean]
    # @example
    #   FFaker::Boolean.boolean                  #=> false
    #   FFaker::Boolean.boolean(true_ratio: 0.9) #=> false
    def boolean(true_ratio: 0.5)
      rand < true_ratio
    end

    alias random maybe
    alias sample maybe
  end
end
