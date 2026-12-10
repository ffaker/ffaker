# frozen_string_literal: true

require_relative 'helper'

class TestNumber < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::Number, :number, :decimal, :between)

  def setup
    @tester = FFaker::Number
  end

  def test_number
    assert_kind_of Integer, @tester.number
    assert_predicate @tester.number.digits, :one?
    assert_equal 3, @tester.number(digits: 3).digits.count
    assert_match(/\d/, @tester.number.to_s)
    assert_match(/\d{3}/, @tester.number(digits: 3).to_s)
  end

  def test_number_when_invalid_argument
    error = assert_raises(ArgumentError) { @tester.number(digits: 0) }
    assert_equal('Digits cannot be less than 1', error.message)
  end

  def test_decimal
    assert_kind_of Float, @tester.decimal

    whole_digits = rand(2..5)
    fractional_digits = rand(2..5)
    decimal = @tester.decimal(whole_digits: whole_digits, fractional_digits: fractional_digits)

    assert_equal decimal.to_s.split('.').first.size, whole_digits
    assert_equal decimal.to_s.split('.').last.size, fractional_digits
  end

  def test_decimal_when_invalid_argument
    error = assert_raises(ArgumentError) { @tester.decimal(whole_digits: 0) }
    assert_equal('Digits cannot be less than 1', error.message)

    error = assert_raises(ArgumentError) { @tester.decimal(fractional_digits: 0) }
    assert_equal('Digits cannot be less than 1', error.message)
  end

  def test_between
    from = -50
    to = 50
    assert_random_between(from..to) { @tester.between(from: from, to: to) }
    assert_instance_of Integer, @tester.between(from: from, to: to)

    from = -50.0
    to = 50.0
    assert_random_between(from..to) { @tester.between(from: from, to: to) }
    assert_instance_of Float, @tester.between(from: from, to: to)
  end
end
