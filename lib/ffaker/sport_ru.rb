# frozen_string_literal: true

module FFaker
  # Inspirations:
  # https://olympic.ru/team/sport/
  # http://ru.sport-wiki.org/vidy-sporta/
  module SportRU
    extend ModuleUtils
    extend self

    ALL = SUMMER + WINTER

    # A summer or winter sport.
    #
    # @return [String]
    # @example
    #   FFaker::SportRU.name #=> "Софтбол"
    def name
      fetch_sample(ALL)
    end

    # A summer sport.
    #
    # @return [String]
    # @example
    #   FFaker::SportRU.summer #=> "Стрельба"
    def summer
      fetch_sample(SUMMER)
    end

    # A winter sport.
    #
    # @return [String]
    # @example
    #   FFaker::SportRU.winter #=> "Фигурное катание на коньках"
    def winter
      fetch_sample(WINTER)
    end
  end
end
