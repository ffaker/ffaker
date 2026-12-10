# frozen_string_literal: true

require_relative 'helper'

class TestLoremTW < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::LoremTW,
    :paragraph, :paragraphs, :sentence, :sentences, :word, :words
  )

  def test_paragraph
    assert_greater_than_or_equal_to FFaker::LoremTW.paragraph.length, 3 * 4 * 2
  end

  def test_sentence
    assert_greater_than_or_equal_to FFaker::LoremTW.sentence.length, 4 * 2
  end

  def test_paragraphs
    assert_greater_than_or_equal_to FFaker::LoremTW.paragraphs.length, 2
  end

  def test_paragraphs_is_not_a_string_representation_of_an_array
    refute_match(/[\[\]]+/, [FFaker::LoremTW.paragraphs].flatten.join(' '))
  end

  def test_paragraphs_is_an_array
    assert_instance_of Array, FFaker::LoremTW.paragraphs
  end

  def test_sentences
    assert_greater_than_or_equal_to FFaker::LoremTW.sentences.length, 2
  end

  def test_sentences_is_an_array
    assert_instance_of Array, FFaker::LoremTW.sentences
  end

  def test_sentences_via_to_s_produces_string_terminated_with_period
    string = FFaker::LoremTW.sentences.to_s

    assert_instance_of String, string
    assert_match(/。$/, string)
  end

  def test_sentences_to_s_joins_with_spaces_and_ends_with_chinese_period
    sentences = FFaker::LoremTW.sentences(2)

    assert_kind_of FFaker::LoremTW::Sentences, sentences
    assert_equal "#{sentences.join(' ').delete_suffix(',')}。", sentences.to_s
  end

  def test_sentences_to_s_is_interpolated_as_a_paragraph
    sentences = FFaker::LoremTW.sentences(1)

    assert_equal "> #{sentences.join(' ').delete_suffix(',')}。", "> #{sentences}"
  end

  def test_words
    assert_greater_than_or_equal_to FFaker::LoremTW.words.length, 2
  end

  def test_word
    assert_greater_than_or_equal_to FFaker::LoremTW.word.length, 1
  end
end
