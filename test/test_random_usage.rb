# frozen_string_literal: true

require_relative 'helper'

# Generators must draw randomness from FFaker::Random so that results are
# repeatable with FFaker::Random.seed. Array#sample and Array#shuffle use the
# global RNG unless given `random:`, so use ModuleUtils#fetch_sample and
# ModuleUtils#shuffle instead.
class TestRandomUsage < Test::Unit::TestCase
  GLOBAL_RNG_CALL = /\.(?:sample|shuffle)\b(?!\(\s*random:)/

  def test_generators_do_not_use_the_global_rng
    offenses = Dir[File.join(FFaker::BASE_LIB_PATH, 'ffaker', '*.rb')].flat_map do |path|
      File.foreach(path).with_index(1).filter_map do |line, number|
        "#{File.basename(path)}:#{number}: #{line.strip}" if line.match?(GLOBAL_RNG_CALL)
      end
    end

    assert_empty(offenses, "Use fetch_sample/shuffle instead of Array#sample/#shuffle:\n#{offenses.join("\n")}")
  end
end
