# frozen_string_literal: true

require_relative 'helper'

class TestVenue < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::Venue, :name)

  def test_name
    assert_match(/\A[., a-z]+\z/i, FFaker::Venue.name)
  end
end
