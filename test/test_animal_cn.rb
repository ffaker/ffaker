# frozen_string_literal: true

require_relative 'helper'

class TestAnimalsCN < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::AnimalCN, :common_name)

  def setup
    @tester = FFaker::AnimalCN
  end

  def test_name
    assert_includes @tester::COMMON_NAMES, @tester.common_name
  end
end
