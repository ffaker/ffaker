# frozen_string_literal: true

require_relative 'helper'

class TestAnimalsBR < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::AnimalBR, :common_name)

  def setup
    @tester = FFaker::AnimalBR
  end

  def test_name
    assert_includes @tester::COMMON_NAMES, @tester.common_name
  end
end
