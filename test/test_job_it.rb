# frozen_string_literal: true

require_relative 'helper'

class TestFakerJobIT < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::JobIT, :title)

  def setup
    @tester = FFaker::JobIT
  end

  def test_title
    assert_match(/\A(\p{L}+\.? ?){3,}\z/, @tester.title)
  end
end
