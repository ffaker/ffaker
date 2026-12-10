# frozen_string_literal: true

require_relative 'helper'

class TestAddressCHIT < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::AddressCHIT, :canton)

  def test_ch_it_canton
    FFaker::AddressCHIT::CANTON.each do |canton|
      assert_match(/\A[- a-zàâ]+\z/i, canton)
    end
  end
end
