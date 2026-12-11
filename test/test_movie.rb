# frozen_string_literal: true

require_relative 'helper'

class TestMovie < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(FFaker::Movie, :title, :rating)

  def setup
    @tester = FFaker::Movie
  end

  def test_title
    assert_match(/[ a-z]+/, FFaker::Movie.title)
  end

  def test_rating
    assert_includes FFaker::Movie::RATINGS, @tester.rating
  end

  def test_title_from_formula
    assert_match(/\S/, @tester.send(:title_from_formula))
    assert_deterministic { @tester.send(:title_from_formula) }
  end

  def test_every_title_formula
    @tester.const_get(:TITLE_FORMULAS).each do |formula|
      title = @tester.instance_exec(&formula)

      assert_kind_of String, title
      assert_match(/\S/, title)
    end
  end
end
