# frozen_string_literal: true

require_relative 'helper'

class TestAddressBE < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::AddressBE,
    :appartment_number, :city, :province, :street_address, :street_name, :zip_code
  )

  def setup
    @tester = FFaker::AddressBE
  end

  def test_city
    assert_match(/[ a-z]+/, @tester.city)
  end

  def test_province
    assert_match(/[ a-z]/, @tester.province)
  end

  def test_zip_code
    assert_match(/\A[1-9]\d{3}\z/, @tester.zip_code)
  end

  def test_street_name
    assert_match(/[ a-z]+/, @tester.street_name)
  end

  def test_street_address
    assert_match(/[ a-z]+/, @tester.street_address)
  end

  def test_street_address_with_secondary
    assert_match(/\A.+ \d{1,3}[ab]? bus \d{1,2}\z/, @tester.street_address(true))
  end

  def test_appartment_number
    assert_match(/\A\d{1,2}\z/, @tester.appartment_number)
  end

  def test_building_number
    assert_match(/\A\d{1,3}[a-b]?\z/, @tester.building_number)
  end
end
