# frozen_string_literal: true

require_relative 'helper'

class TestFakerFood < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::Food,
    :vegetable, :fruit, :meat, :herb_or_spice
  )

  def test_vegetable
    assert_match(%r{\A[-/ íó'a-z0-9]+\z}i, FFaker::Food.vegetable)
  end

  def test_fruit
    assert_match(/\A[ a-z0-9]+\z/i, FFaker::Food.fruit)
  end

  def test_meat
    assert_match(/\A[, a-z0-9]+\z/i, FFaker::Food.meat)
  end

  def test_herb_or_spice
    assert_match(/\A[-, a-z0-9]+\z/i, FFaker::Food.herb_or_spice)
  end

  def test_ingredient
    ingredients = FFaker::Food::VEGETABLE + FFaker::Food::FRUIT + FFaker::Food::MEAT + FFaker::Food::HERB_SPICE

    10.times { assert_includes ingredients, FFaker::Food.ingredient }
    assert_deterministic { FFaker::Food.ingredient }
  end
end
