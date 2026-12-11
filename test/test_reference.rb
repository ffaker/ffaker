# frozen_string_literal: true

require_relative 'helper'
require 'open3'
require 'rbconfig'

# Runs scripts/reference.rb, which builds REFERENCE.md, in its own process:
# the script overrides the global #warn, so it must not be loaded here.
class TestReference < Minitest::Test
  ROOT = File.expand_path('..', __dir__)
  SCRIPT = File.join(ROOT, 'scripts', 'reference.rb')

  def self.result
    @result ||= Open3.capture3(RbConfig.ruby, '-w', SCRIPT, chdir: ROOT)
  end

  def setup
    @output, @errors, @status = self.class.result
  end

  def test_runs_without_errors_or_warnings
    assert_predicate @status, :success?, @errors
    assert_empty @errors
  end

  # The script marks every method that raised with ‼️.
  def test_no_method_raises
    failures = @output.lines.grep(/‼️/)

    assert_empty failures, "Methods raised while building the reference:\n#{failures.join}"
  end

  def test_table_of_contents_matches_sections
    links = @output.scan(/^ \* \[(\S+)\]\(#(\S+)\)$/)
    anchors = @output.scan(%r{^<a id="(\S+)"></a>$}).flatten
    headings = @output.scan(/^## (\S+)$/).flatten

    refute_empty links
    assert_equal links.map(&:first), headings
    assert_equal links.map(&:last), anchors
  end

  def test_every_section_lists_methods
    sections = @output.split(/^## /).drop(1)

    sections.each do |section|
      name = section.lines.first.strip

      assert_match(/^\| `\w+[?!]?`/, section, "#{name} lists no methods")
    end
  end
end
