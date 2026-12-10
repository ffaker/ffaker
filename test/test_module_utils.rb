# frozen_string_literal: true

require_relative 'helper'

class TestModuleUtils < Minitest::Test
  def test_provides_a_k_method_for_generating_constant_arrays
    obj = Object.new
    obj.extend FFaker::ModuleUtils
    result = obj.k %w[1 2 3]

    assert_predicate result, :frozen?
    result.each { |e| assert_predicate e, :frozen? }
  end

  def test_unique
    generator = Object.new
    generator.extend FFaker::ModuleUtils
    # returns [1 1 2 2 1 1 2 2 ..][call_index]
    def generator.test
      index = Thread.current[:test_unique] ||= 0
      Thread.current[:test_unique] = (index > 2 ? 0 : index + 1)
      (index / 2) + 1
    end

    assert_equal(1, generator.unique.test)
    assert_equal(2, generator.unique.test)

    Thread.new do
      assert_equal(1, generator.unique.test)
      assert_equal(2, generator.unique.test)

      assert_raises FFaker::UniqueUtils::RetryLimitExceeded do
        generator.unique.test
      end

      generator.unique.clear
      generator.unique.test
    end.join

    assert_raises FFaker::UniqueUtils::RetryLimitExceeded do
      generator.unique.test
    end

    FFaker::UniqueUtils.clear
    generator.unique.test
  end

  def test_luhn_check
    obj = Object.new
    obj.extend FFaker::ModuleUtils

    assert_equal '6', obj.luhn_check('97248708')
    assert_equal '4', obj.luhn_check('1789372997')
    assert_equal '1', obj.luhn_check('8899982700037')
    assert_equal '0', obj.luhn_check('1234567820001')
  end

  # Regression test for https://github.com/ffaker/ffaker/issues/550
  #
  # ffaker 2.23.0 did not define FFaker::UUID yet, so FFaker::UUID fell through
  # to const_missing. All-uppercase names pass the /[a-z]/ guard and were treated
  # as data-file constants, so a missing data file raised Errno::ENOENT.
  # Unknown constants should raise the standard NameError instead.
  def test_const_missing_raises_name_error_for_unknown_all_caps_constants
    assert_raises(NameError) { FFaker.const_missing(:UNKNOWN_CONSTANT) }
  end

  def test_const_missing_does_not_raise_enoent_for_submodule_names
    # Calling const_missing directly for an autoloaded sub-module name must
    # raise NameError, not Errno::ENOENT from the data-file branch.
    %i[UUID AWS SSN HTML].each do |name|
      assert_raises(NameError) { FFaker.const_missing(name) }
    end
  end
end
