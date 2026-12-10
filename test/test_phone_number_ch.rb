# frozen_string_literal: true

require_relative 'helper'

class TestPhoneNumberCH < Test::Unit::TestCase
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::PhoneNumberCH,
    :phone_number, :home_work_phone_number, :mobile_phone_number, :free_phone_number,
    :shared_cost_phone_number, :premium_rate_phone_number
  )

  COUNTRY_PREFIX = '(?:\+41|0041|0)'
  SUBSCRIBER_NUMBER = '(?:\d{7}| \d{3} \d{2} \d{2})'

  def setup
    @tester = FFaker::PhoneNumberCH
  end

  def test_phone_number
    assert_match(/\A#{COUNTRY_PREFIX}\d{2,3}#{SUBSCRIBER_NUMBER}\z/o, @tester.phone_number)
  end

  def test_home_work_phone_number
    assert_number_with_prefixes(@tester::AREA_PREFIX, @tester.home_work_phone_number)
  end

  def test_mobile_phone_number
    assert_number_with_prefixes(@tester::MOBILE_PREFIX, @tester.mobile_phone_number)
  end

  def test_free_phone_number
    assert_number_with_prefixes(@tester::FREE_PHONE_PREFIX, @tester.free_phone_number)
  end

  def test_shared_cost_phone_number
    assert_number_with_prefixes(@tester::SHARED_COST_PREFIX, @tester.shared_cost_phone_number)
  end

  def test_premium_rate_phone_number
    assert_number_with_prefixes(@tester::PREMIUM_RATE_PREFIX, @tester.premium_rate_phone_number)
  end

  private

  def assert_number_with_prefixes(prefixes, number)
    assert_match(/\A#{COUNTRY_PREFIX}(?:#{prefixes.join('|')})#{SUBSCRIBER_NUMBER}\z/, number)
  end
end
