# frozen_string_literal: true

module FFaker
  # Proxy returned by {ModuleUtils#retry_until}.
  #
  # It calls the wrapped generator again until the result satisfies a condition.
  class RetryUtils
    # Raised when no generated value satisfies the condition within the retry limit.
    class RetryLimitExceeded < StandardError
    end

    def initialize(generator, condition, max_retries)
      @generator = generator
      @condition = condition
      @max_retries = max_retries
    end

    private

    def method_missing(name, ...)
      @max_retries.times do
        result = @generator.public_send(name, ...)
        return result if @condition.call(result)
      end

      raise RetryLimitExceeded, "Retry limit exceeded for #{name}"
    end

    def respond_to_missing?(name, include_all = false)
      @generator.respond_to?(name, include_all) || super
    end
  end
end
