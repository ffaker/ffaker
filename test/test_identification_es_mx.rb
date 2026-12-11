# frozen_string_literal: true

require_relative 'helper'

class TestIdentificationMX < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::IdentificationMX,
    :rfc_persona_moral, :rfc_persona_fisica, :curp
  )

  def test_rfc_persona_moral
    re = /\A[a-zñÑ&]{3}\d{2}[0-1][0-9][0-3][0-9][a-z0-9]{3}\z/i

    assert_match(re, FFaker::IdentificationMX.rfc_persona_moral)
  end

  def test_rfc_persona_fisica
    re = /\A[a-zñÑ]{4}\d{2}[0-1][0-9][0-3][0-9][a-z0-9]{3}\z/i

    assert_match(re, FFaker::IdentificationMX.rfc_persona_fisica)
  end

  def test_curp
    or_curp_states_abbr = FFaker::IdentificationMX::ESTADOS_CURP.join('|')
    re = /
      \A[a-z][aeioux][a-z]{2}\d{2}[0-1]\d[0-3]\d[hm](?:#{or_curp_states_abbr})[bcdfghjklmñpqrstvwxyz]{3}[0-9a-z]\d\z
    /uix

    assert_match(re, FFaker::IdentificationMX.curp)
  end

  def test_rfc
    re = /\A[a-zñÑ&]{3,4}\d{2}[0-1][0-9][0-3][0-9][a-z0-9]{3}\z/i

    10.times { assert_match(re, FFaker::IdentificationMX.rfc) }
    assert_deterministic { FFaker::IdentificationMX.rfc }
  end
end
