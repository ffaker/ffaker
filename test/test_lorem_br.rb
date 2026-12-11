# frozen_string_literal: true

require_relative 'helper'

class TestLoremBR < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::LoremBR,
    :paragraph, :sentence, :phrase, :paragraphs, :sentences, :phrases, :words, :word, :characters
  )

  CHARACTERS = /\A[A-Za-zÀ-ü0-9]+\z/i
  WORD = /\A[A-Za-zÀ-ü-]+\z/i
  WORDS = /[ A-Za-zÀ-ü\-.]+/i

  def test_paragraph
    assert_match(WORDS, FFaker::LoremBR.paragraph)
  end

  def test_sentence
    assert_match(WORDS, FFaker::LoremBR.sentence)
    # One in five calls to sentence(0) gives a single word, which must not end in " ."
    100.times { assert_match(/\A\S+( \S+)*\.\z/, FFaker::LoremBR.sentence(0)) }
  end

  def test_phrase
    assert_match(WORDS, FFaker::LoremBR.phrase)
  end

  def test_paragraphs
    assert_match(WORDS, FFaker::LoremBR.paragraphs.join(' '))
  end

  def test_sentences
    assert_match(WORDS, FFaker::LoremBR.sentences.join(' '))
  end

  def test_phrases
    assert_match(WORDS, FFaker::LoremBR.phrases.join(' '))
  end

  def test_words
    assert_match(WORDS, FFaker::LoremBR.words.join(' '))
  end

  def test_word
    assert_match(WORD, FFaker::LoremBR.word)
  end

  def test_characters
    assert_match(CHARACTERS, FFaker::LoremBR.characters)
    assert_equal 255, FFaker::LoremBR.characters.length
    assert_equal 10, FFaker::LoremBR.characters(10).length
    assert_equal '', FFaker::LoremBR.characters(-1)
  end

  def test_word_collection_uniqueness
    assert_equal(FFaker::Lorem::WORDS, FFaker::Lorem::WORDS.uniq)
  end
end
