# frozen_string_literal: true

require_relative 'helper'

class TestFakerIdentificationKR < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::IdentificationKR, :rrn)

  def setup
    @tester = FFaker::IdentificationKR
  end

  def test_rrn
    assert_match(/\A\d{6}-\d{7}\z/, @tester.rrn)
  end

  def test_rrn_starts_with_valid_birth_date
    100.times do
      rrn = @tester.rrn
      birth = Date.strptime(rrn[0, 6], '%y%m%d')

      assert_includes 1970..1999, birth.year, rrn
    rescue Date::Error
      flunk "Invalid birth date in #{rrn}"
    end
  end
end
