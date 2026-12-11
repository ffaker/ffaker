# frozen_string_literal: true

require_relative 'helper'

class TestAddressBR < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::AddressBR,
    :zip_code, :state, :state_abbr, :city, :street_prefix, :street, :complement, :neighborhood, :full_address
  )

  def test_zip_code
    assert_match(/\d{5}-\d{3}/, FFaker::AddressBR.zip_code)
  end

  def test_state
    assert_includes FFaker::AddressBR::STATE, FFaker::AddressBR.state
  end

  def test_state_abbr
    assert_includes FFaker::AddressBR::STATE_ABBR, FFaker::AddressBR.state_abbr
  end

  def test_city
    assert_includes FFaker::AddressBR::CITY, FFaker::AddressBR.city
  end

  def test_street_prefix
    assert_includes FFaker::AddressBR::STREET_PREFIX, FFaker::AddressBR.street_prefix
  end

  def test_street
    prefixes = FFaker::AddressBR::STREET_PREFIX

    assert_match(/\A(#{prefixes.join('|')})(?: [\p{Alpha}-]+)+\z/, FFaker::AddressBR.street)
  end

  def test_complement
    assert_match(/\A(?:Apartamento \d{3}|Casa Térrea|Fundos)\z/, FFaker::AddressBR.complement)
  end

  def test_neighborhood
    neighborhood_prefix = FFaker::AddressBR.neighborhood.split.first

    assert_includes FFaker::AddressBR::NEIGHBORHOOD_PREFIXES, neighborhood_prefix
  end

  def test_full_address
    assert_match(/\A[\p{Alpha}\d, -]+\z/, FFaker::AddressBR.full_address)
  end

  def test_full_address_with_complement
    parts = FFaker::AddressBR.full_address(with_complement: true).split(', ')

    assert_equal 7, parts.size
    assert_match(/\A(?:Apartamento \d{3}|Casa Térrea|Fundos)\z/, parts[2])
    assert_equal 'Brazil', parts.last
    assert_deterministic { FFaker::AddressBR.full_address(with_complement: true) }
  end
end
