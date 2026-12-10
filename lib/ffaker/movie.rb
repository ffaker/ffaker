# frozen_string_literal: true

module FFaker
  # Generates movie titles and ratings.
  module Movie
    extend ModuleUtils
    extend self

    SUFFIXES = [
      'from Hell', 'from Outer Space', 'from Mars', 'from the Black Lagoon',
      'with a Thousand Faces', 'from Across the Ocean', 'Who Fell to Earth', 'That Came to Dinner'
    ].freeze
    COLORS = %w[Red Yellow Black White].freeze

    RATINGS = %w[G PG PG-13 R NC-17].freeze # According to MPAA

    TITLE_FORMULAS = [
      -> { "#{fetch_sample(NOUNS)} 2: Electric Boogaloo" },
      -> { "The #{fetch_sample(NOUNS)} Without a #{fetch_sample(NOUNS)}" },
      -> { "The #{fetch_sample(NOUNS)} from #{rand(0...20_000)} Leagues" },
      -> { "#{simple_title}: The #{FFaker::Name.name} Story" },
      -> { "When #{FFaker::Name.first_name} Met #{FFaker::Name.first_name}" },
      -> { "Dr. #{fetch_sample(NOUNS)}" },
      -> { "Je Vous Presente, #{FFaker::Name.first_name}" },
      -> { "#{rand(0...2999)} A.D." },
      -> { "The #{fetch_sample(NOUNS)} from #{FFaker::Address.neighborhood}" },
      -> { "Christmas on #{FFaker::Address.street_name}" },
      -> { "The #{fetch_sample(COLORS)} Rose of #{FFaker::AddressUK.country}" },
      -> { "Hard Boiled #{fetch_sample(NOUNS)}" },
      lambda do
        title = simple_title
        "#{title} 2: Son of #{title}"
      end
    ].freeze
    private_constant :TITLE_FORMULAS

    # A movie title.
    #
    # @return [String]
    # @example
    #   FFaker::Movie.title #=> "Killer Identity 2: Son of Killer Identity"
    def title
      case rand(0..3)
      when 0 then title_with_prefix
      when 1 then title_with_suffix
      when 2 then simple_title
      when 3 then title_from_formula
      end
    end

    # A US film rating, such as "PG-13".
    #
    # @return [String]
    # @example
    #   FFaker::Movie.rating #=> "G"
    def rating
      fetch_sample(RATINGS)
    end

    private

    def title_with_prefix
      "#{fetch_sample(PREFIXES)} #{maybe_adj_or_adv}#{fetch_sample(NOUNS)}"
    end

    def title_with_suffix
      "The #{maybe_adj_or_adv}#{fetch_sample(NOUNS)} #{fetch_sample(SUFFIXES)}"
    end

    def maybe_adj_or_adv
      "#{fetch_sample(ADJ_AND_ADV)} " if rand(0..1) == 1
    end

    def simple_title
      "#{fetch_sample(ADJ_AND_ADV)} #{fetch_sample(NOUNS)}"
    end

    def title_from_formula
      instance_exec(&TITLE_FORMULAS[rand(0...TITLE_FORMULAS.size)])
    end
  end
end
