# frozen_string_literal: true

require_relative 'helper'

class TestAddressCHFR < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::AddressCHFR, :canton)

  def test_ch_fr_canton
    assert_match(/\A[- a-zàâäèéêëîïôœùûüÿç]+\z/i, FFaker::AddressCHFR.canton)
  end
end
