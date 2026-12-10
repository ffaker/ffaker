# frozen_string_literal: true

module FFaker
  # Proxy returned by {ModuleUtils#unique}.
  #
  # It forwards calls to the wrapped generator and retries until it gets a
  # value it has not returned before for the same method and arguments.
  class UniqueUtils
    # Raised when no new unique value is found within the retry limit.
    class RetryLimitExceeded < StandardError
    end

    class << self
      # The unique proxy for a generator, created on first use.
      #
      # @param generator [Module] The generator module.
      # @param max_retries [Integer] Attempts per call before giving up.
      # @return [UniqueUtils]
      def add_instance(generator, max_retries)
        instances[generator] ||= FFaker::UniqueUtils.new(generator, max_retries)
      end

      # The unique proxies of the current thread, keyed by generator.
      #
      # @return [Hash{Module => UniqueUtils}]
      def instances
        Thread.current[:ffaker_unique_utils] ||= {}
      end

      # Forgets every previous result of every unique proxy in the current thread.
      #
      # @return [void]
      # @example
      #   FFaker::UniqueUtils.clear
      def clear
        instances.each_value(&:clear)
        instances.clear
      end
    end

    def initialize(generator, max_retries)
      @generator = generator
      @max_retries = max_retries
    end

    # Forgets the previous results of this proxy.
    #
    # @return [void]
    # @example
    #   FFaker::Name.unique.clear
    def clear
      previous_results.clear
    end

    private

    def method_missing(name, *args, **kwargs)
      @max_retries.times do
        result = @generator.public_send(name, *args, **kwargs)

        next if previous_results[[name, args, kwargs]].include?(result)

        previous_results[[name, args, kwargs]] << result
        return result
      end

      raise RetryLimitExceeded, "Retry limit exceeded for #{name}"
    end

    def respond_to_missing?(name, *)
      @generator.respond_to?(name, *) || super
    end

    def previous_results
      @previous_results ||= Hash.new { |hash, key| hash[key] = Set.new }
    end
  end
end
