# frozen_string_literal: true

require_relative 'helper'

class TestCoursePhilosophie < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::CoursesFR::Philosophie, :lesson)

  def setup
    @subject = FFaker::CoursesFR::Philosophie
  end

  def test_lesson
    assert @subject::LESSONS.include?(@subject.lesson)
  end
end
