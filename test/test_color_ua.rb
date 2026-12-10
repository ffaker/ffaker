# frozen_string_literal: true

require_relative 'helper'

class TestColorUA < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::ColorUA, :name)

  def test_name
    assert_match(/\A[а-яА-ЯіїєґІЇЄҐ’\-\s]+\z/, FFaker::ColorUA.name)
  end
end
