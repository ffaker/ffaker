# frozen_string_literal: true

require_relative 'helper'

class TestFakerIdentificationPL < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::IdentificationPL,
    :pesel, :identity_card, :drivers_license
  )

  def setup
    @tester = FFaker::IdentificationPL
  end

  def test_pesel
    assert_match(/\A\d{11}\z/, @tester.pesel)
  end

  # pesel only picks dates up to today, so the 22nd- and 23rd-century
  # month offsets are checked directly.
  def test_pesel_birthdate_century_offsets
    {
      Date.new(1850, 3, 7) => '508307',
      Date.new(1950, 3, 7) => '500307',
      Date.new(2050, 3, 7) => '502307',
      Date.new(2150, 3, 7) => '504307',
      Date.new(2250, 3, 7) => '506307'
    }.each do |date, expected|
      assert_equal expected, @tester.send(:pesel_birthdate, date)
    end
  end

  def test_identity_card
    assert_match(/\A[A-Z]{3}\d{6}\z/, @tester.identity_card)
  end

  def test_drivers_license
    assert_match(%r{\A\d{5}/\d{2}/\d{4}\z}, @tester.drivers_license)
  end
end
