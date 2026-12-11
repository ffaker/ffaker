# frozen_string_literal: true

require_relative 'helper'

class TestLorem < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::Lorem,
    :paragraph, :sentence, :phrase, :paragraphs, :sentences, :phrases, :words, :word, :characters
  )

  def test_paragraph
    assert_match(/[ a-z]+/, FFaker::Lorem.paragraph)
  end

  def test_sentence
    assert_match(/[ a-z]+/, FFaker::Lorem.sentence)
    # One in five calls to sentence(0) gives a single word, which must not end in " ."
    100.times { assert_match(/\A\S+( \S+)*\.\z/, FFaker::Lorem.sentence(0)) }
  end

  # Modules such as HipsterIpsum include Lorem with word lists that hold
  # proper nouns, so sentence must only capitalize the first word.
  def test_sentence_keeps_the_case_of_later_words
    generator = Object.new.extend(FFaker::ModuleUtils, FFaker::Lorem)
    generator.define_singleton_method(:words) { |_count| ['yr', 'Cosby Sweater'] }

    assert_equal 'Yr Cosby Sweater.', generator.sentence
  end

  def test_phrase
    assert_match(/[ a-z]+/, FFaker::Lorem.phrase)
  end

  def test_paragraphs
    assert_match(/[ a-z]+/, FFaker::Lorem.paragraphs.join(' '))
  end

  def test_sentences
    assert_match(/[ a-z]+/, FFaker::Lorem.sentences.join(' '))
  end

  def test_phrases
    assert_match(/[ a-z]+/, FFaker::Lorem.phrases.join(' '))
  end

  def test_words
    assert_match(/[ a-z]+/, FFaker::Lorem.words.join(' '))
  end

  def test_word
    assert_match(/[a-z]+/, FFaker::Lorem.word)
  end

  def test_characters
    assert_match(/[a-z0-9]+/, FFaker::Lorem.characters)
    assert_equal 255, FFaker::Lorem.characters.length
    assert_equal 10, FFaker::Lorem.characters(10).length
    assert_equal '', FFaker::Lorem.characters(-1)
  end

  def test_word_collection_uniqueness
    assert_equal(FFaker::Lorem::WORDS, FFaker::Lorem::WORDS.uniq)
  end
end
