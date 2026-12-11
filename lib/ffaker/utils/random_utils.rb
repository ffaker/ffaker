# frozen_string_literal: true

module FFaker
  # Methods for returning repeatably-random data using the internal
  # Random Number Generator. You should not need to use this directly, it is
  # automatically included when you `include ModuleUtils` in a FFaker module.
  module RandomUtils
    # Returns a random number from the internal Random Number Generator. Can be
    # used in place of `rand` or `Kernel.rand`.
    #
    # @example
    #   FFaker::Name.rand       #=> 0.9124
    #   FFaker::Name.rand(10)   #=> 0
    #   FFaker::Name.rand(1..6) #=> 4
    def rand(max = nil)
      FFaker::Random.rand(max)
    end

    # Performs Array#sample on `list` using the internal Random Number
    # Generator so that the results are deterministic.
    #
    # * Returns one random item from `list`.
    # * Pass `count: n` as a keyword argument, where `n` is an integer, to
    # return *n* items from `list`
    #
    # @example
    #   FFaker::Name.fetch_sample(%w[a b c d])           #=> "c"
    #   FFaker::Name.fetch_sample(%w[a b c d], count: 2) #=> ["b", "c"]
    def fetch_sample(list, count: nil)
      if count
        list.sample(count, random: FFaker::Random)
      elsif list.is_a?(Range)
        FFaker::Random.rand(list)
      else
        list.sample(random: FFaker::Random)
      end
    end

    # Performs the same action as `Array#shuffle` (returns a randomly-reordered
    # copy of `list`) except that it uses the internal Random Number Generator
    # so that the results are deterministic.
    #
    # @example
    #   FFaker::Name.shuffle([1, 2, 3]) #=> [3, 1, 2]
    def shuffle(list)
      list.shuffle(random: FFaker::Random)
    end
  end
end
