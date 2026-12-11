# frozen_string_literal: true

require_relative 'helper'

class TestFFaker < Minitest::Test
  include DeterministicHelper

  def test_version
    assert_kind_of String, FFaker::VERSION
  end

  def test_numerify
    assert_match(/\d{3}/, FFaker.numerify('###'))
    assert_deterministic { FFaker.numerify('###') }
  end

  def test_numerify_with_array
    assert_match(/\d{3}/, FFaker.numerify(['###', '###']))
    assert_deterministic { FFaker.numerify(['###', '###']) }
  end

  def test_letterify
    assert_match(/[a-z]{3}/, FFaker.letterify('???'))
    assert_deterministic { FFaker.letterify('???') }
  end

  def test_letterify_with_array
    assert_match(/[a-z]{3}/, FFaker.letterify(['???', '???']))
    assert_deterministic { FFaker.letterify(['???', '???']) }
  end

  def test_bothify
    assert_match(/[a-z]{3}\d{3}/, FFaker.bothify('???###'))
    assert_deterministic { FFaker.bothify('???###') }
  end

  def test_bothify_with_array
    assert_match(/[a-z]{3}\d{3}/, FFaker.bothify(['???###', '???###']))
    assert_deterministic { FFaker.bothify(['???###', '???###']) }
  end

  def test_hexify
    assert_match(/\A[0-9A-F]{4} [0-9A-F]{4}\z/, FFaker.hexify('#### ####'))
    assert_deterministic { FFaker.hexify('#### ####') }
  end

  def test_hexify_with_array
    assert_match(/\A[0-9A-F]{4}\z/, FFaker.hexify(['####', '####']))
    assert_deterministic { FFaker.hexify(['####', '####']) }
  end
end
