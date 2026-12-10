# frozen_string_literal: true

require_relative 'helper'

class TestFakerFoodPL < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::FoodPL,
    :food, :processed, :unprocessed, :vegetable, :fruit,
    :meat, :herb, :spice, :fermented, :diary, :preserves
  )

  def setup
    @tester = FFaker::FoodPL
  end

  def test_food
    assert_match(/\w+/, @tester.food)
  end

  def test_processed
    assert_match(/\w+/, @tester.processed)
  end

  def test_unprocessed
    assert_match(/\w+/, @tester.unprocessed)
  end

  def test_vegetable
    assert_includes(@tester::VEGETABLES, @tester.vegetable)
  end

  def test_fruit
    assert_includes(@tester::FRUITS, @tester.fruit)
  end

  def test_herb
    assert_includes(@tester::HERBS, @tester.herb)
  end

  def test_spice
    assert_includes(@tester::SPICES, @tester.spice)
  end

  def test_meat
    assert_includes(@tester::MEATS, @tester.meat)
  end

  def test_fermented
    assert_includes(@tester::FERMENTED, @tester.fermented)
  end

  def test_diary
    assert_includes(@tester::DIARY, @tester.diary)
  end

  def test_preserves
    assert_includes(@tester::PRESERVES, @tester.preserves)
  end
end
