# frozen_string_literal: true

require_relative 'helper'

class TestFakerNameJA < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::NameJA,
    :last_name, :first_name, :last_first, :name
  )

  def setup
    @tester = FFaker::NameJA
  end

  def test_first_name
    assert_includes(@tester::FIRST_NAMES, @tester.first_name)
  end

  def test_last_name
    assert_includes(@tester::LAST_NAMES, @tester.last_name)
  end

  def test_last_first
    assert_last_first(@tester.last_first)
  end

  def test_name
    assert_last_first(@tester.name)
  end

  private

  def assert_last_first(actual)
    assert(
      @tester::LAST_NAMES.any? do |last_name|
        actual.start_with?(last_name) && @tester::FIRST_NAMES.include?(actual.delete_prefix(last_name))
      end,
      "Expected #{actual} to be a last name followed by a first name"
    )
  end
end
