# frozen_string_literal: true

require_relative 'array_utils'
require_relative 'random_utils'
require_relative 'retry_utils'
require_relative 'unique_utils'

module FFaker
  # Shared behaviour for every generator module.
  #
  # Generators `extend` this module, which gives them random sampling from
  # {RandomUtils}, lazy loading of data-file constants, {#unique} and {#retry_until}.
  module ModuleUtils
    include RandomUtils

    # Freezes an array and its elements. Data constants are built with it.
    #
    # @param arg [Array, #to_a] The values to wrap.
    # @return [Array]
    # @example
    #   SIZES = k(%w[S M L])
    # @see ArrayUtils.const_array
    def k(arg)
      FFaker::ArrayUtils.const_array(arg)
    end

    # Loads an uppercase constant from the module's data file on first use.
    #
    # For example, FFaker::Name::LAST_NAMES is read from
    # lib/ffaker/data/name/last_names, one value per line.
    #
    # @param const_name [Symbol] The missing constant.
    # @return [Array<String>]
    # @raise [NameError] if there is no data file for the constant.
    def const_missing(const_name)
      return super if const_name.match?(/[a-z]/) || autoload?(const_name) # Not a data-file constant.

      load_data_constant(const_name) || super
    end

    # Converts a CamelCase name to snake_case, and :: to /.
    #
    # @param string [String] The name to convert.
    # @return [String]
    # @example
    #   FFaker::Name.underscore('AddressCHDE') #=> "address_chde"
    def underscore(string)
      string.gsub('::', '/')
            .gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2')
            .gsub(/([a-z\d])([A-Z])/, '\1_\2')
            .tr('-', '_')
            .downcase
    end

    # A proxy that never returns the same value twice for the same method and arguments.
    #
    # @param max_retries [Integer] Attempts per call before giving up.
    # @return [UniqueUtils]
    # @example
    #   FFaker::Name.unique.first_name #=> "Lisa"
    #   FFaker::Name.unique.first_name #=> "Paul"
    #   FFaker::UniqueUtils.clear # forget all previous results
    # @see UniqueUtils
    def unique(max_retries = 10_000)
      FFaker::UniqueUtils.add_instance(self, max_retries)
    end

    # A proxy that keeps generating values until the block returns true.
    #
    # @param limit [Integer] Attempts per call before giving up.
    # @yieldparam value [Object] A generated value.
    # @yieldreturn [Boolean] Whether to accept the value.
    # @return [RetryUtils]
    # @raise [ArgumentError] if no block is given.
    # @example
    #   FFaker::Name.retry_until { |name| name.size > 6 }.first_name #=> "Chantay"
    #   FFaker::Name.retry_until(limit: 10) { |name| name.include?(' ') }.name #=> "Lisa Kunde"
    # @see RetryUtils
    def retry_until(limit: 100, &condition)
      raise ArgumentError, 'A block is required' unless condition

      FFaker::RetryUtils.new(self, condition, limit)
    end

    # The Luhn check digit for a string of digits.
    #
    # @param number [String] The digits, without the check digit.
    # @return [String] A single digit.
    # @example
    #   FFaker::Name.luhn_check('7992739871') #=> "3"
    # @see http://en.wikipedia.org/wiki/Luhn_algorithm
    def luhn_check(number)
      sum = number.chars
                  .map(&:to_i)
                  .reverse
                  .each_with_index
                  .sum { |digit, index| index.even? ? (2 * digit).digits.sum : digit }
      ((10 - (sum % 10)) % 10).to_s
    end

    private

    # Loads lib/ffaker/data/<module>/<constant> into the constant, or returns nil if there is no such file.
    def load_data_constant(const_name)
      mod_name = ancestors.first.to_s.split('::').last
      data_path = "#{FFaker::BASE_LIB_PATH}/ffaker/data/#{underscore(mod_name)}/#{underscore(const_name.to_s)}"
      const_set(const_name, k(File.read(data_path, mode: 'r:UTF-8').split("\n")))
    rescue Errno::ENOENT
      nil
    end
  end
end
