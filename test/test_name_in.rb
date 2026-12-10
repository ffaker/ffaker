# frozen_string_literal: true

require_relative 'helper'

class TestNameIN < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::NameIN,
    :name, :name_male, :name_female, :first_name_male, :first_name_female, :last_name
  )

  def setup
    @tester = FFaker::NameIN
  end

  def test_first_name_female
    assert_includes(@tester::FIRST_NAMES_FEMALE, @tester.first_name_female)
  end

  def test_first_name_male
    assert_includes(@tester::FIRST_NAMES_MALE, @tester.first_name_male)
  end

  def test_last_name
    assert_includes(@tester::LAST_NAMES, @tester.last_name)
  end

  def test_name_male
    first_name, last_name = @tester.name_male.split(' ', 2)

    assert_includes(@tester::FIRST_NAMES_MALE, first_name)
    assert_includes(@tester::LAST_NAMES, last_name)
  end

  def test_name_female
    first_name, last_name = @tester.name_female.split(' ', 2)

    assert_includes(@tester::FIRST_NAMES_FEMALE, first_name)
    assert_includes(@tester::LAST_NAMES, last_name)
  end

  def test_name
    first_name, last_name = @tester.name.split(' ', 2)

    assert_includes(@tester::FIRST_NAMES_MALE + @tester::FIRST_NAMES_FEMALE, first_name)
    assert_includes(@tester::LAST_NAMES, last_name)
  end
end
