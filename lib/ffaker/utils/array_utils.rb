# frozen_string_literal: true

require_relative 'random_utils'

module FFaker
  # Helpers for the frozen data arrays that generators sample from.
  #
  # Arrays built with {.const_array} are extended with this module.
  module ArrayUtils
    extend RandomUtils

    # Freezes an array and its elements, and extends it with {ArrayUtils}.
    #
    # @param argument [Array, #to_a] The values to wrap.
    # @return [Array]
    # @example
    #   FFaker::ArrayUtils.const_array(%w[a b]) #=> ["a", "b"] (frozen)
    def self.const_array(argument)
      array = argument.is_a?(Array) ? argument : argument.to_a
      array.extend ArrayUtils
      freeze_all(array)
    end

    # Picks distinct random elements from an array.
    #
    # @param array [Array] The array to pick from.
    # @param num [Integer] Number of elements.
    # @return [Array]
    # @deprecated Use {RandomUtils#fetch_sample} with count: instead.
    # @example
    #   FFaker::ArrayUtils.random_pick(%w[a b c d], 2) #=> ["d", "a"]
    def self.random_pick(array, num)
      warn '[ArrayUtils.random_pick] is deprecated. Please use the ModuleUtils#fetch_sample method'
      fetch_sample(array, count: num)
    end

    # Picks one random element from an array.
    #
    # @param array [Array] The array to pick from.
    # @return [Object]
    # @deprecated Use {RandomUtils#fetch_sample} instead.
    # @example
    #   FFaker::ArrayUtils.rand(%w[a b c d]) #=> "b"
    def self.rand(array)
      warn '[ArrayUtils.rand] is deprecated. Please use the ModuleUtils#fetch_sample method'
      fetch_sample(array)
    end

    # Freezes every element of an array, then the array itself.
    #
    # @param array [Array] The array to freeze.
    # @return [Array]
    # @example
    #   FFaker::ArrayUtils.freeze_all(%w[a b]).frozen? #=> true
    def self.freeze_all(array)
      array.each(&:freeze)
      array.freeze
      array
    end

    # Returns a shuffled copy of an array, using {FFaker::Random}.
    #
    # @param array [Array] The array to shuffle.
    # @return [Array]
    # @example
    #   FFaker::ArrayUtils.shuffle([1, 2, 3]) #=> [3, 1, 2]
    def self.shuffle(array)
      array.sort_by { FFaker::Random.rand }
    end

    # Picks distinct random elements from this array.
    #
    # @param num [Integer] Number of elements.
    # @return [Array]
    # @deprecated Use {RandomUtils#fetch_sample} with count: instead.
    # @example
    #   %w[a b c d].extend(FFaker::ArrayUtils).random_pick(2) #=> ["d", "b"]
    def random_pick(num)
      warn '[ArrayUtils#random_pick] is deprecated. Please use the ModuleUtils#fetch_sample method'
      ArrayUtils.random_pick(self, num)
    end

    # Picks one random element from this array.
    #
    # @return [Object]
    # @deprecated Use {RandomUtils#fetch_sample} instead.
    # @example
    #   %w[a b c d].extend(FFaker::ArrayUtils).rand #=> "a"
    def rand
      warn '[ArrayUtils#rand] is deprecated. Please use the ModuleUtils#fetch_sample method'
      ArrayUtils.rand(self)
    end

    # Freezes every element of this array, then the array itself.
    #
    # @return [Array]
    # @example
    #   %w[a b].extend(FFaker::ArrayUtils).freeze_all.frozen? #=> true
    def freeze_all
      ArrayUtils.freeze_all(self)
    end

    # Returns a shuffled copy of this array, using {FFaker::Random}.
    #
    # @return [Array]
    # @example
    #   [1, 2, 3].extend(FFaker::ArrayUtils).shuffle #=> [1, 3, 2]
    def shuffle
      ArrayUtils.shuffle(self)
    end
  end
end
