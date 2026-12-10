# frozen_string_literal: true

module FFaker
  # Loosely based on http://html-ipsum.com/
  # Requires FFaker::Lorem module
  module HTMLIpsum
    extend ModuleUtils
    extend self

    # An HTML link.
    #
    # @param word_count [Integer] Number of words in the link text and title.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.a #=> "<a href=\"#blanditiis\" title=\"Laboriosam possimus\">Distinctio amet</a>"
    def a(word_count = 2)
      "<a href=\"##{word}\" title=\"#{words(word_count).capitalize}\">#{words(word_count).capitalize}</a>"
    end

    # An HTML paragraph.
    #
    # @param count [Integer] Number of sentences, or of paragraphs when include_breaks is set.
    # @param options [Hash] Options.
    # @option options [Boolean] :fancy Use {#fancy_string} for the content, with markup.
    # @option options [Boolean] :include_breaks Join paragraphs with <br> tags.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.p                 #=> "<p>Libero iure iste inventore voluptate impedit explicabo similique..."
    #   FFaker::HTMLIpsum.p(1, fancy: true) #=> "<p><a href=\"#non\" title=\"Expedita et\">Earum labore</a></p>"
    def p(count = 3, options = {})
      fancy, include_breaks = options.values_at(:fancy, :include_breaks)
      return content_tag_for(:p, fancy_string(count, include_breaks)) if fancy

      content_tag_for(:p, include_breaks ? paragraphs(count) : paragraph(count))
    end

    # An HTML definition list.
    #
    # @param definitions [Integer] Number of terms.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.dl #=> "<dl><dt>Suscipit</dt><dd>Quidem quas aspernatur veniam cupiditate repellendus qui ..."
    def dl(definitions = 2)
      content_tag_for(:dl, repeat(definitions) { definition })
    end

    # An HTML unordered list of short sentences.
    #
    # @param items [Integer] Number of list items.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.ul_short #=> "<ul><li>Earum ratione excepturi eius.</li><li>Itaque ad delectus corrupti pe..."
    def ul_short(items = 3)
      list_tag_for(:ul, items) { sentence(2) }
    end

    # An HTML unordered list of paragraphs.
    #
    # @param items [Integer] Number of list items.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.ul_long #=> "<ul><li>Perferendis placeat rerum cum suscipit quos iste. Eius vitae ratione ..."
    def ul_long(items = 3)
      list_tag_for(:ul, items) { paragraph(2) }
    end

    # An HTML ordered list of short sentences.
    #
    # @param items [Integer] Number of list items.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.ol_short #=> "<ol><li>Consequatur eum eos facilis incidunt vitae.</li><li>Hic ab ut repell..."
    def ol_short(items = 3)
      list_tag_for(:ol, items) { sentence(2) }
    end

    # An HTML ordered list of paragraphs.
    #
    # @param items [Integer] Number of list items.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.ol_long #=> "<ol><li>Sint aliquam iusto totam occaecati quisquam ab. Dicta ipsum adipisci ..."
    def ol_long(items = 3)
      list_tag_for(:ol, items) { paragraph(2) }
    end

    # An HTML unordered list of links.
    #
    # @param items [Integer] Number of list items.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.ul_links #=> "<ul><li><a href=\"#quia\" title=\"Hic\">Velit</a></li><li><a href=\"#corpori..."
    def ul_links(items = 3)
      list_tag_for(:ul, items) { a(1) }
    end

    # An HTML table with a four-column header.
    #
    # @param rows [Integer] Number of body rows.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.table #=> "<table><thead><tr><th>Vitae</th><th>Omnis</th><th>Maxime</th><th>Eius</th></tr>..."
    def table(rows = 3)
      head = content_tag_for(:thead, content_tag_for(:tr, repeat(4) { content_tag_for(:th, word.capitalize) }))
      content_tag_for(:table, head + content_tag_for(:tbody, repeat(rows) { table_row }))
    end

    # A full HTML body with headings, paragraphs, lists, a table and code.
    #
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.body #=> "<h1>Quo distinctio</h1><table><thead><tr><th>Ut</th><th>Impedit</th><th>Magni</t..."
    def body
      [
        content_tag_for(:h1, words(2).capitalize),
        repeat(rand(0..3)) { content_tag_for(:p, fancy_string) },
        table(rand(0..3)),
        heading_with_list(:h2, :ol),
        blockquote,
        heading_with_list(:h3, :ul),
        code_block
      ].join
    end

    # Text mixing plain sentences with <strong>, <em>, <code> and <a> fragments.
    #
    # @param count [Integer] Number of fragments.
    # @param include_breaks [Boolean] Whether to join fragments with <br> tags instead of spaces.
    # @return [String]
    # @example
    #   FFaker::HTMLIpsum.fancy_string #=> "<strong>Numquam excepturi</strong> <code>placeat libero</code> <ins>exer..."
    def fancy_string(count = 3, include_breaks = false)
      fragments = k(fancy_fragments + FFaker::Lorem.paragraphs(count - 1))
      fetch_sample(fragments, count: count).join(include_breaks ? '<br>' : ' ')
    end

    private

    def content_tag_for(element, content)
      "<#{element}>#{content}</#{element}>"
    end

    def list_tag_for(element, items)
      content_tag_for(element, repeat(items) { content_tag_for(:li, yield) })
    end

    def repeat(count, &)
      Array.new([count, 0].max, &).join
    end

    def fancy_fragments
      [content_tag_for(:strong, words(2).capitalize), content_tag_for(:em, paragraph),
       content_tag_for(:mark, paragraph)] +
        %i[del ins sub sup code small].map { |tag| content_tag_for(tag, words(2)) } + [a(2)]
    end

    def blockquote
      content_tag_for(:blockquote, content_tag_for(:p, paragraphs(3)))
    end

    def code_block
      content_tag_for(:pre, content_tag_for(:code, "
            ##{word} h1 a {
              display: block;
              width: 300px;
              height: 80px;
            }
          "))
    end

    def heading_with_list(heading, list)
      content_tag_for(heading, words(2).capitalize) + list_tag_for(list, rand(0..3)) { paragraph(1) }
    end

    def definition
      content_tag_for(:dt, words(1).capitalize) + content_tag_for(:dd, paragraph(2))
    end

    def table_row
      content_tag_for(:tr, repeat(3) { content_tag_for(:td, words(1).capitalize) } + content_tag_for(:td, a))
    end

    def word
      FFaker::Lorem.word
    end

    def words(word_count = 3)
      FFaker::Lorem.words(word_count).join(' ')
    end

    def sentence(word_count = 3)
      FFaker::Lorem.sentence(word_count)
    end

    def paragraph(sentence_count = 3)
      FFaker::Lorem.paragraph(sentence_count)
    end

    def paragraphs(paragraph_count = 3)
      FFaker::Lorem.paragraphs(paragraph_count).join('<br>')
    end
  end
end
