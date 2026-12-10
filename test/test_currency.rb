# frozen_string_literal: true

require_relative 'helper'

class TestCurrency < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::Currency,
    :code, :name, :symbol
  )
end
