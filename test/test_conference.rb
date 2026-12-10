# frozen_string_literal: true

require_relative 'helper'

class TestConference < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::Conference, :name)

  def test_name
    assert_match(/1\+|[ a-z]+/i, FFaker::Conference.name)
  end
end
