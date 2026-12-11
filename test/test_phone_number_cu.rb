# frozen_string_literal: true

require_relative 'helper'

class TestPhoneNumberCU < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::PhoneNumberCU,
    :mobile_phone_prefix, :home_work_phone_prefix, :phone_prefix,
    :mobile_phone_number, :home_work_phone_number, :general_phone_number,
    :international_mobile_phone_number, :international_home_work_phone_number,
    :international_phone_number,
    :e164_mobile_phone_number, :e164_home_work_phone_number, :e164_phone_number
  )

  def setup
    @tester = FFaker::PhoneNumberCU
  end

  def test_mobile_phone_prefix
    assert_includes FFaker::PhoneNumberCU::MOBILE_OPERATORS_PREFIX, @tester.mobile_phone_prefix
  end

  def test_home_work_phone_prefix
    assert_includes FFaker::PhoneNumberCU::HOME_WORK_OPERATORS_PREFIX, @tester.home_work_phone_prefix
  end

  def test_phone_prefix
    10.times do
      assert_includes FFaker::PhoneNumberCU::OPERATORS_PREFIX, @tester.phone_prefix
    end
  end

  def test_mobile_phone_number
    assert_match(/05 \d{3} \d{4}/,
                 FFaker::PhoneNumberCU.mobile_phone_number)
  end

  def test_home_work_phone_number
    assert_match(/\(0(7\) \d{3}|\d{2}\) \d{2}) \d{4}/,
                 FFaker::PhoneNumberCU.home_work_phone_number)
  end

  def test_general_phone_number
    10.times do
      assert_match(/((05|\(07\)) \d{3}|\(0\d{2}\) \d{2}) \d{4}/,
                   FFaker::PhoneNumberCU.general_phone_number)
    end
  end

  def test_international_mobile_phone_number
    assert_match(/(00|\+)535 \d{3} \d{4}/,
                 FFaker::PhoneNumberCU.international_mobile_phone_number)
  end

  def test_international_home_work_phone_number
    assert_match(/(00|\+)53(7 \d{3}|\d{2} \d{2}) \d{4}/,
                 FFaker::PhoneNumberCU.international_home_work_phone_number)
  end

  def test_international_phone_number
    10.times do
      assert_match(/(00|\+)53((5|7) \d{3}|\d{2} \d{2}) \d{4}/,
                   FFaker::PhoneNumberCU.international_phone_number)
    end
  end

  # E.164 format tests
  #
  def test_e164_mobile_phone_number
    assert_match(/535\d{7}/,
                 FFaker::PhoneNumberCU.e164_mobile_phone_number)
  end

  def test_e164_home_work_phone_number
    assert_match(/53(7\d{7}|\d{2}\d{6})/,
                 FFaker::PhoneNumberCU.e164_home_work_phone_number)
  end

  def test_e164_phone_number
    10.times do
      assert_match(/53((5|7)\d{7}|\d{2}\d{6})/,
                   FFaker::PhoneNumberCU.e164_phone_number)
    end
  end

  def test_phone_number
    general = /((05|\(07\)) \d{3}|\(0\d{2}\) \d{2}) \d{4}/
    international = /(00|\+)53((5|7) \d{3}|\d{2} \d{2}) \d{4}/
    e164 = /53\d{8}/

    10.times do
      assert_match(/\A(?:#{general}|#{international}|#{e164})\z/, @tester.phone_number)
    end
    assert_deterministic { @tester.phone_number }
  end
end
