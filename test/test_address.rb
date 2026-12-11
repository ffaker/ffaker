# frozen_string_literal: true

require_relative 'helper'

class TestAddress < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::Address,
    :building_number, :city, :city_prefix, :city_suffix, :secondary_address,
    :street_address, :street_name, :street_suffix, :neighborhood,
    :country, :country_code, :time_zone
  )

  assert_methods_are_deterministic(
    FFaker::AddressUS,
    :state, :state_abbr, :zip_code
  )

  def test_building_number
    assert_match(/\A\d{3,5}\z/, FFaker::Address.building_number)
  end

  def test_city
    assert_match(/[ a-z]+/, FFaker::Address.city)
  end

  def test_city_prefix
    assert_match(/[ a-z]/, FFaker::Address.city_prefix)
  end

  def test_city_suffix
    assert_match(/[ a-z]/, FFaker::Address.city_suffix)
  end

  def test_secondary_address
    assert_match(/[ a-z]/, FFaker::Address.secondary_address)
  end

  def test_street_address
    assert_match(/[ a-z]/, FFaker::Address.street_address)
  end

  def test_street_name
    assert_match(/[ a-z]/, FFaker::Address.street_name)
  end

  def test_street_suffix
    assert_match(/[ a-z]/, FFaker::Address.street_suffix)
  end

  def test_uk_country
    assert_match(/[ a-z]/, FFaker::AddressUK.country)
    assert_deterministic { FFaker::AddressUK.country }
  end

  def test_uk_county
    assert_match(/[ a-z]/, FFaker::AddressUK.county)
    assert_deterministic { FFaker::AddressUK.county }
  end

  def test_uk_postcode
    assert_match(/[ a-z]/, FFaker::AddressUK.postcode)
    assert_deterministic { FFaker::AddressUK.postcode }
  end

  def test_us_state
    assert_match(/[ a-z]/, FFaker::AddressUS.state)
  end

  def test_us_state_abbr
    assert_match(/[A-Z]/, FFaker::AddressUS.state_abbr)
  end

  def test_zip_code
    assert_match(/[0-9]/, FFaker::AddressUS.zip_code)
  end

  def test_zip_code_frozen
    refute_predicate FFaker::AddressUS.zip_code, :frozen?
  end

  def test_neighborhood
    assert_match(/[ a-z]+/, FFaker::Address.neighborhood)
  end

  def test_country
    assert_match(/[ a-z]+/, FFaker::Address.country)
  end

  def test_country_by_county_code
    assert_match('Ukraine', FFaker::Address.country('UA'))
    assert_deterministic { FFaker::Address.country('UA') }
  end

  def test_country_code
    assert_match(/[A-Z]{2}/, FFaker::Address.country_code)
  end

  def test_country_code_of_particular_country
    assert_match('UA', FFaker::Address.country_code('Ukraine'))
    assert_match(/[A-Z]{2}/, FFaker::Address.country_code('Foo'))
    assert_deterministic { FFaker::Address.country_code('Ukraine') }
  end

  def test_time_zone
    assert_includes FFaker::Address::TIME_ZONE, FFaker::Address.time_zone
  end

  def test_deprecated_us_state
    assert_output(nil, /deprecated/) do
      assert_includes FFaker::AddressUS::STATE, FFaker::Address.us_state
    end
  end

  def test_deprecated_us_state_abbr
    assert_output(nil, /deprecated/) do
      assert_includes FFaker::AddressUS::STATE_ABBR, FFaker::Address.us_state_abbr
    end
  end

  def test_deprecated_uk_county
    assert_output(nil, /deprecated/) do
      assert_includes FFaker::AddressUK::COUNTY, FFaker::Address.uk_county
    end
  end

  def test_deprecated_uk_country
    assert_output(nil, /deprecated/) do
      assert_includes FFaker::AddressUK::COUNTRY, FFaker::Address.uk_country
    end
  end

  def test_deprecated_uk_postcode
    assert_output(nil, /deprecated/) do
      assert_match(/\A[A-Z]{1,2}\d[A-Z\d]? \d[A-Z]{2}\z/, FFaker::Address.uk_postcode)
    end
  end
end
