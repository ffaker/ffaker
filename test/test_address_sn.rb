# frozen_string_literal: true

require_relative 'helper'

class TestAddressSn < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::AddressSN,
    :region, :departement, :arrondissement
  )

  def setup
    @subject = FFaker::AddressSN
  end

  def test_region
    assert_includes FFaker::AddressSN::REGIONS, FFaker::AddressSN.region
  end

  def test_departement
    assert_includes FFaker::AddressSN::DEPARTEMENTS, FFaker::AddressSN.departement
  end

  def test_arrondissement
    assert_includes FFaker::AddressSN::ARRONDISSEMENTS, FFaker::AddressSN.arrondissement
  end
end
