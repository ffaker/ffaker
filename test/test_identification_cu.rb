# frozen_string_literal: true

require_relative 'helper'
require 'date'

class TestFakerIdentificationCU < Test::Unit::TestCase
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::IdentificationCU, :ci)

  def setup
    @tester = FFaker::IdentificationCU
  end

  def test_ci
    100.times do
      id_number = @tester.ci
      assert_match(/\A\d{11}\z/, id_number)
      assert_valid_birth_date(id_number)
    end
  end

  def test_ci_covers_both_centuries_and_all_days
    centuries = Set.new
    days = Set.new
    2000.times do
      id_number = @tester.ci
      centuries << (id_number[6].to_i < 6 ? 1900 : 2000)
      days << id_number[4, 2].to_i
    end

    assert_equal(Set[1900, 2000], centuries)
    assert_include(days, 31)
  end

  private

  def assert_valid_birth_date(id_number)
    year = full_year(id_number[0, 2].to_i, id_number[6].to_i)
    month = id_number[2, 2].to_i
    day = id_number[4, 2].to_i

    assert(::Date.valid_date?(year, month, day), "#{id_number} has an invalid birth date")
    assert_between(::Date.new(year, month, day), ::Date.new(1900, 1, 1)..::Date.today)
  end

  def full_year(year, century_digit)
    case century_digit
    when 0..5 then 1900 + year
    when 6..8 then 2000 + year
    else flunk("Unexpected century digit #{century_digit}")
    end
  end
end
