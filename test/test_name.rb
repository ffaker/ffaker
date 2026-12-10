# frozen_string_literal: true

require_relative 'helper'

class TestFakerName < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::Name,
    :name, :name_with_prefix, :female_name_with_prefix, :male_name_with_prefix,
    :name_with_suffix, :female_name_with_suffix, :male_name_with_suffix,
    :name_with_prefix_suffix, :female_name_with_prefix_suffix, :male_name_with_prefix_suffix,
    :first_name, :first_name_female, :first_name_male, :last_name,
    :prefix, :female_prefix, :male_prefix, :other_prefix, :suffix, :pronouns,
    :html_safe_name, :html_safe_last_name
  )

  def setup
    @tester = FFaker::Name
  end

  def test_name
    assert_match(/(\w+\.? ?){2,3}/, @tester.name)
  end

  def test_html_safe_name
    assert_match(/(\w+\.? ?){2,3}/, @tester.html_safe_name)
  end

  def test_name_with_prefix
    prefix, name, last_name = @tester.name_with_prefix.split(/\s+/)

    assert_includes(@tester::PREFIXES, prefix)
    refute_empty(name)
    refute_empty(last_name)
  end

  def test_female_name_with_prefix
    prefix, name, last_name = @tester.female_name_with_prefix.split(/\s+/)

    assert_includes(@tester::FEMALE_PREFIXES, prefix)
    assert_includes(@tester::FIRST_NAMES_FEMALE, name)
    refute_empty(last_name)
  end

  def test_male_name_with_prefix
    prefix, name, last_name = @tester.male_name_with_prefix.split(/\s+/)

    assert_includes(@tester::MALE_PREFIXES, prefix)
    assert_includes(@tester::FIRST_NAMES_MALE, name)
    refute_empty(last_name)
  end

  def test_name_with_suffix
    name, last_name, suffix = @tester.name_with_suffix.split(/\s+/)

    assert_includes(@tester::SUFFIXES, suffix)
    refute_empty(name)
    refute_empty(last_name)
  end

  def test_female_name_with_suffix
    name, last_name, suffix = @tester.female_name_with_suffix.split(/\s+/)

    assert_includes(@tester::SUFFIXES, suffix)
    assert_includes(@tester::FIRST_NAMES_FEMALE, name)
    refute_empty(last_name)
  end

  def test_male_name_with_suffix
    name, last_name, suffix = @tester.male_name_with_suffix.split(/\s+/)

    assert_includes(@tester::SUFFIXES, suffix)
    assert_includes(@tester::FIRST_NAMES_MALE, name)
    refute_empty(last_name)
  end

  def test_name_with_prefix_suffix
    prefix, name, last_name, suffix = @tester.name_with_prefix_suffix.split(/\s+/)

    assert_includes(@tester::PREFIXES, prefix)
    assert_includes(@tester::SUFFIXES, suffix)
    refute_empty(name)
    refute_empty(last_name)
  end

  def test_female_name_with_prefix_suffix
    prefix, name, last_name, suffix = @tester.female_name_with_prefix_suffix.split(/\s+/)

    assert_includes(@tester::FEMALE_PREFIXES, prefix)
    assert_includes(@tester::SUFFIXES, suffix)
    assert_includes(@tester::FIRST_NAMES_FEMALE, name)
    refute_empty(last_name)
  end

  def test_male_name_with_prefix_suffix
    prefix, name, last_name, suffix = @tester.male_name_with_prefix_suffix.split(/\s+/)

    assert_includes(@tester::MALE_PREFIXES, prefix)
    assert_includes(@tester::SUFFIXES, suffix)
    assert_includes(@tester::FIRST_NAMES_MALE, name)
    refute_empty(last_name)
  end

  def test_first_name
    assert_includes(@tester::FIRST_NAMES, @tester.first_name)
  end

  def test_first_name_female
    assert_includes @tester::FIRST_NAMES_FEMALE, @tester.first_name_female
  end

  def test_first_name_male
    assert_includes @tester::FIRST_NAMES_MALE, @tester.first_name_male
  end

  def test_last_name
    assert_includes(@tester::LAST_NAMES, @tester.last_name)
  end

  def test_html_safe_last_name
    assert_includes(@tester::LAST_NAMES, @tester.html_safe_last_name)
  end

  def test_prefix
    assert_includes(@tester::PREFIXES, @tester.prefix)
  end

  def test_female_prefix
    assert_includes(@tester::FEMALE_PREFIXES, @tester.female_prefix)
  end

  def test_male_prefix
    assert_includes(@tester::MALE_PREFIXES, @tester.male_prefix)
  end

  def test_other_prefix
    assert_includes(@tester::OTHER_PREFIXES, @tester.other_prefix)
  end

  def test_suffix
    assert_match(/[A-Z][a-z]*\.?/, @tester.suffix)
  end

  def test_pronouns
    assert_includes(@tester::PRONOUNS, @tester.pronouns)
  end
end
