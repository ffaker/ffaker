# frozen_string_literal: true

module FFaker
  # Loosely based on http://html-ipsum.com/
  # Requires FFaker::Lorem module
  module HTMLIpsum
    extend ModuleUtils
    extend self

    def a(word_count = 2)
      "<a href=\"##{word}\" title=\"#{words(word_count).capitalize}\">#{words(word_count).capitalize}</a>"
    end

    def p(count = 3, options = {})
      fancy, include_breaks = options.values_at(:fancy, :include_breaks)
      text = if fancy
               fancy_string(count, include_breaks)
             else
               include_breaks ? paragraphs(count) : paragraph(count)
             end
      content_tag_for(:p, text)
    end

    def dl(definitions = 2)
      content_tag_for(:dl, repeat(definitions) { definition })
    end

    def ul_short(items = 3)
      list_tag_for(:ul, items) { sentence(2) }
    end

    def ul_long(items = 3)
      list_tag_for(:ul, items) { paragraph(2) }
    end

    def ol_short(items = 3)
      list_tag_for(:ol, items) { sentence(2) }
    end

    def ol_long(items = 3)
      list_tag_for(:ol, items) { paragraph(2) }
    end

    def ul_links(items = 3)
      list_tag_for(:ul, items) { a(1) }
    end

    def table(rows = 3)
      head = content_tag_for(:thead, content_tag_for(:tr, repeat(4) { content_tag_for(:th, word.capitalize) }))
      content_tag_for(:table, head + content_tag_for(:tbody, repeat(rows) { table_row }))
    end

    def body
      [
        content_tag_for(:h1, words(2).capitalize),
        repeat(rand(0..3)) { content_tag_for(:p, fancy_string) },
        table(rand(0..3)),
        heading_with_list(:h2, :ol),
        content_tag_for(:blockquote, content_tag_for(:p, paragraphs(3))),
        heading_with_list(:h3, :ul),
        content_tag_for(:pre, content_tag_for(:code, code_snippet))
      ].join
    end

    def fancy_string(count = 3, include_breaks = false)
      sep = include_breaks ? '<br>' : ' '
      a = k([
        content_tag_for(:strong, words(2).capitalize),
        content_tag_for(:em, paragraph),
        content_tag_for(:mark, paragraph),
        *%i[del ins sub sup code small].map { |tag| content_tag_for(tag, words(2)) },
        (a 2).to_s
      ] + FFaker::Lorem.paragraphs(count - 1))
      fetch_sample(a, count: count).join(sep)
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

    def heading_with_list(heading, list)
      content_tag_for(heading, words(2).capitalize) + list_tag_for(list, rand(0..3)) { paragraph(1) }
    end

    def definition
      content_tag_for(:dt, words(1).capitalize) + content_tag_for(:dd, paragraph(2))
    end

    def table_row
      content_tag_for(:tr, repeat(3) { content_tag_for(:td, words(1).capitalize) } + content_tag_for(:td, a))
    end

    def code_snippet
      "
            ##{word} h1 a {
              display: block;
              width: 300px;
              height: 80px;
            }
          "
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
