# frozen_string_literal: true

require_relative 'helper'

class TestCode < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::Code, :ean, :npi)

  def test_npi_legacy_regexp
    assert_match(/\A(1|2)[0-9]{9}\z/, FFaker::Code.npi(legacy: true))
  end

  def test_npi
    FFaker::Random.seed = 523_456_789

    assert_equal '7411850515', FFaker::Code.npi
  end

  def test_deterministic_npi
    FFaker::Random.seed = 42
    v = FFaker::Code.npi
    FFaker::Random.reset!

    assert_equal v, FFaker::Code.npi
  end

  def test_valid_npi
    FFaker::Random.seed = 123_456_789

    assert_equal '2410167607', FFaker::Code.npi
  end

  def test_ean
    assert_match(/^\d{13}$/, FFaker::Code.ean)
  end

  def test_ean_deterministic
    FFaker::Random.seed = 10

    assert_equal '1399378750693', FFaker::Code.ean
  end
end
