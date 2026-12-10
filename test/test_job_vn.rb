# frozen_string_literal: true

require_relative 'helper'

class TestFakerJobVN < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::JobVN, :title)

  def setup
    @tester = FFaker::JobVN
  end

  def test_title
    assert_greater_than_or_equal_to @tester.title.length, 1
  end

  def test_nouns
    assert_kind_of Array, @tester::JOB_NOUNS
  end
end
