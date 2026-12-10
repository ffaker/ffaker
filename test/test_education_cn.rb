# frozen_string_literal: true

require_relative 'helper'

class TestFakerEducationCN < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::EducationCN, :degree, :major, :location, :school)

  def setup
    @tester = FFaker::EducationCN
  end

  def test_degree
    assert_match(/[\u4e00-\u9fa5]{4,}/, @tester.degree)
  end

  def test_major
    assert_match(/[\u4e00-\u9fa5]{2,}/, @tester.major)
  end

  def test_location
    assert_match(/[\u4e00-\u9fa5]{2,}/, @tester.location)
  end

  def test_school
    assert_match(/[\u4e00-\u9fa5]{4,}/, @tester.school)
  end
end
