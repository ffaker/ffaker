# frozen_string_literal: true

require_relative 'helper'

class TestCourseMathematiques < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::CoursesFR::Mathematiques, :lesson)

  def setup
    @subject = FFaker::CoursesFR::Mathematiques
  end

  def test_lesson
    assert @subject::LESSONS.include?(@subject.lesson)
  end
end
