# frozen_string_literal: true

require_relative 'helper'

class TestAddressFR < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::AddressFR,
    :city, :full_address, :street_name, :postal_code, :region
  )
end
