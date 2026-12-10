# frozen_string_literal: true

module FFaker
  # Inspirations:
  # https://pl.wikipedia.org/wiki/Kategoria:Dyscypliny_sportowe
  # https://pl.wikipedia.org/wiki/Igrzyska_olimpijskie
  module SportPL
    extend ModuleUtils
    extend self

    ALL = SUMMER + WINTER

    # A summer or winter sport.
    #
    # @return [String]
    # @example
    #   FFaker::SportPL.name #=> "Rzut oszczepem"
    def name
      fetch_sample(ALL)
    end

    # A summer sport.
    #
    # @return [String]
    # @example
    #   FFaker::SportPL.summer #=> "Kajakarstwo regatowe"
    def summer
      fetch_sample(SUMMER)
    end

    # A winter sport.
    #
    # @return [String]
    # @example
    #   FFaker::SportPL.winter #=> "Snowboarding"
    def winter
      fetch_sample(WINTER)
    end
  end
end
