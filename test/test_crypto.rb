# frozen_string_literal: true

require_relative 'helper'

class TestCrypto < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::Crypto, :sha256)

  def test_sha256
    assert_kind_of String, FFaker::Crypto.sha256
    assert_equal 64, FFaker::Crypto.sha256.length
    assert_match(/\A[a-z\d]{64}\z/, FFaker::Crypto.sha256)
  end
end
