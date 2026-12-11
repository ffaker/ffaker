# frozen_string_literal: true

require_relative 'helper'

class TestFakerNameGR < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::NameGR,
    :male_first_name, :male_last_name, :female_first_name, :female_last_name,
    :male_full_name, :female_full_name, :last_name, :first_name
  )

  def setup
    @tester = FFaker::NameGR
  end

  def test_male_first_name
    assert_includes @tester::MALE_FIRST_NAMES, @tester.male_first_name
  end

  def test_male_last_name
    assert_includes @tester::MALE_LAST_NAMES, @tester.male_last_name
  end

  def test_female_first_name
    assert_includes @tester::FEMALE_FIRST_NAMES, @tester.female_first_name
  end

  def test_female_last_name
    assert_includes @tester::FEMALE_LAST_NAMES, @tester.female_last_name
  end

  def test_male_full_name
    names = @tester.male_full_name.split

    assert_includes @tester::MALE_FIRST_NAMES, names[0]
    assert_includes @tester::MALE_LAST_NAMES, names[1]
  end

  def test_female_full_name
    names = @tester.female_full_name.split

    assert_includes @tester::FEMALE_FIRST_NAMES, names[0]
    assert_includes @tester::FEMALE_LAST_NAMES, names[1]
  end

  # For random names
  def test_last_name
    all_names = @tester::MALE_LAST_NAMES + @tester::FEMALE_LAST_NAMES

    assert_includes all_names, @tester.last_name
  end

  def test_first_name
    all_names = @tester::MALE_FIRST_NAMES + @tester::FEMALE_FIRST_NAMES

    assert_includes all_names, @tester.first_name
  end

  def test_full_name_male
    names = @tester.full_name(:male).split

    assert_includes @tester::MALE_FIRST_NAMES, names[0]
    assert_includes @tester::MALE_LAST_NAMES, names[1]
    assert_deterministic { @tester.full_name(:male) }
  end

  def test_full_name_female
    names = @tester.full_name(:female).split

    assert_includes @tester::FEMALE_FIRST_NAMES, names[0]
    assert_includes @tester::FEMALE_LAST_NAMES, names[1]
    assert_deterministic { @tester.full_name(:female) }
  end

  def test_full_name_any
    all_first = @tester::MALE_FIRST_NAMES + @tester::FEMALE_FIRST_NAMES
    all_last = @tester::MALE_LAST_NAMES + @tester::FEMALE_LAST_NAMES

    10.times do
      first, last = @tester.full_name.split

      assert_includes all_first, first
      assert_includes all_last, last
    end
    assert_deterministic { @tester.full_name }
  end

  def test_full_name_invalid_gender
    assert_raises(ArgumentError) { @tester.full_name(:other) }
  end
end
