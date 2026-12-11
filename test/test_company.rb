# frozen_string_literal: true

require_relative 'helper'

class TestCompany < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::Company,
    :bs, :catch_phrase, :name, :suffix
  )

  def setup
    @tester = FFaker::Company
  end

  def test_bs
    assert_match(%r{\A[ \w'/-]+\z}, @tester.bs)
  end

  def test_catch_phrase
    assert_match(%r{\A[ \w'/-]+\z}, @tester.catch_phrase)
  end

  def test_name
    assert_match(/\A[ \w,'-]+\z/, @tester.name)
  end

  def test_suffix
    assert_includes @tester::SUFFIXES, @tester.suffix
  end

  def test_position
    10.times do
      words = @tester.position.split
      positions = @tester::POSITION_PREFIXES + @tester::POSITION_AREAS + @tester::POSITIONS

      assert_includes @tester::POSITIONS, words.last
      words.each { |word| assert_includes positions, word }
    end
    assert_deterministic { @tester.position }
  end
end
