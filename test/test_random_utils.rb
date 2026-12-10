# frozen_string_literal: true

require_relative 'helper'

class TestRandomUtils < Test::Unit::TestCase
  include DeterministicHelper

  LIST = %w[a b c d e].freeze

  def setup
    @tester = Module.new { extend FFaker::RandomUtils }
  end

  def test_fetch_sample_returns_one_item
    assert_include(LIST, @tester.fetch_sample(LIST))
  end

  def test_fetch_sample_with_count
    result = @tester.fetch_sample(LIST, count: 3)

    assert_equal(3, result.size)
    assert_equal(result.uniq, result)
    result.each { |item| assert_include(LIST, item) }
  end

  def test_fetch_sample_with_zero_count
    assert_equal([], @tester.fetch_sample(LIST, count: 0))
  end

  def test_fetch_sample_with_range
    assert_between(@tester.fetch_sample(1..3), 1..3)
  end

  def test_fetch_sample_is_deterministic
    assert_deterministic { @tester.fetch_sample(LIST) }
    assert_deterministic { @tester.fetch_sample(LIST, count: 3) }
    assert_deterministic { @tester.fetch_sample(1..100) }
  end

  def test_shuffle_is_deterministic
    assert_equal(LIST.sort, @tester.shuffle(LIST).sort)
    assert_deterministic { @tester.shuffle(LIST) }
  end
end
