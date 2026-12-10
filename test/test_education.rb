# frozen_string_literal: true

require_relative 'helper'

class TestFakerEducation < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::Education,
    :degree_short, :degree, :major,
    :school_name, :school_generic_name, :school
  )

  def setup
    @tester = FFaker::Education
  end

  def test_degree_short
    assert_match(/.+ in .+/, @tester.degree_short)
  end

  def test_degree
    assert_match(/.+ in .+/, @tester.degree)
  end

  def test_major
    assert_match(/.+ .+/, @tester.major)
  end

  def test_school_name
    assert_match(/.+/, @tester.school_name)
  end

  def test_school_generic_name
    assert_match(/.+/, @tester.school_generic_name)
  end

  def test_school
    assert_match(/.+ .+( .+)?/, @tester.school)
  end
end
