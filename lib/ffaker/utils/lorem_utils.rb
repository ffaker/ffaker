# frozen_string_literal: true

module FFaker
  # Sentences and paragraphs built from a module's own #words.
  #
  # Lorem modules include this and define #word and #words themselves, so
  # each one reads its own WORDS data file.
  module LoremUtils
    # A sentence.
    #
    # @param word_count [Integer] Minimum number of words; a few more are added at random.
    # @return [String]
    # @example
    #   FFaker::Lorem.sentence #=> "Deleniti iure praesentium quas minus officia."
    def sentence(word_count = 4)
      first_word, *last_words = words(word_count + rand(1..5))
      "#{[first_word.capitalize, *last_words].join(' ')}."
    end

    alias phrase sentence

    # An array of sentences.
    #
    # @param sentence_count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::Lorem.sentences(2) #=> ["Corrupti iste inventore commodi lib...", "Id ad veniam at animi."]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { sentence }
    end

    alias phrases sentences

    # A paragraph.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::Lorem.paragraph #=> "Aperiam explicabo perferendis dicta iusto. Facilis quibusdam accusantium volupt..."
    def paragraph(sentence_count = 3)
      sentences(sentence_count + rand(0..2)).join(' ')
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::Lorem.paragraphs(2) #=> ["Dolor eveniet quas culpa consequatu...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end
  end
end
