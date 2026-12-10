# frozen_string_literal: true

module FFaker
  # Inspirations:
  # https://pl.wiktionary.org
  module LoremPL
    extend ModuleUtils
    extend self

    # A single Polish letter.
    #
    # @return [String]
    # @example
    #   FFaker::LoremPL.character #=> "ć"
    def character
      fetch_sample(CHARACTERS)
    end

    # A string of random characters.
    #
    # @param count [Integer] Number of characters.
    # @return [String]
    # @example
    #   FFaker::LoremPL.characters #=> "tkuwńbzolg"
    def characters(count = 10)
      fetch_sample(CHARACTERS, count: count).join
    end

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremPL.word #=> "Kuwejt"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param count [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremPL.words #=> ["wykop", "samotnik", "ściana"]
    def words(count = 3)
      fetch_sample(WORDS, count: count)
    end

    # A sentence.
    #
    # @param count [Integer] Minimum number of words; up to five more are added at random.
    # @return [String]
    # @example
    #   FFaker::LoremPL.sentence #=> "Biceps buchta konkret nosorożec rzęsa aplikacja pole zimowisko nadgarstek."
    def sentence(count = 7)
      sentence = words(count + rand(0..5))
      sentence[rand(3..(sentence.length - 3))] += ',' if sentence.length > 10
      sentence = sentence.join(' ')
      sentence = sentence.capitalize
      "#{sentence}#{end_of_sentence}"
    end

    alias phrase sentence

    # An array of sentences.
    #
    # @param count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremPL.sentences #=> ["Suma aplikacja piston ...", "Burta znaczek tężenie ...", ...]
    def sentences(count = 3)
      (1..count).map { sentence }
    end

    alias phrases sentences

    # A paragraph.
    #
    # @param count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::LoremPL.paragraph #=> "Wyrocznia nagłówek dania bark fala wznieść nadgarstek element inteligentny me..."
    def paragraph(count = 3)
      sentences(count + rand(0..2)).join(' ')
    end

    # An array of paragraphs.
    #
    # @param count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremPL.paragraphs #=> ["Topos tarantula obręcz...", "Pełnia spanikowany obo...", ...]
    def paragraphs(count = 3)
      (1..count).map { paragraph }
    end

    private

    def end_of_sentence
      case rand(10)
      when 0..7 then '.'
      when 8 then '?'
      when 9 then '!'
      end
    end
  end
end
