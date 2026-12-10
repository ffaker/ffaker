# frozen_string_literal: true

require_relative 'helper'

class TestCompanyFR < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::CompanyFR,
    :name, :suffix, :siren, :siret
  )

  def test_name
    assert_match(/[ a-z]+/, FFaker::CompanyFR.name)
  end

  def test_suffix
    assert_match(/[ a-z]+/i, FFaker::CompanyFR.suffix)
  end

  def test_french_siren_number
    siren = FFaker::CompanyFR.siren

    assert_match(/\A\d{9}\z/, siren)
    assert_equal(siren[8], FFaker::CompanyFR.send(:luhn_check, siren[0..-2]).to_s)
  end

  def test_french_siret_number
    siret = FFaker::CompanyFR.siret

    assert_match(/\A\d{14}\z/, siret)
    assert_equal(siret[8], FFaker::CompanyFR.send(:luhn_check, siret[0..7]).to_s)
    assert_equal(siret[13], FFaker::CompanyFR.send(:luhn_check, siret[0..-2]).to_s)
  end
end
