# frozen_string_literal: true

require 'date'

module FFaker
  # Generates dates.
  module Date
    extend FFaker::ModuleUtils
    extend self

    # Generates a random date between 2 dates
    #
    # @example
    #   FFaker::Date.between(Date.new(2024, 1, 1), Date.new(2024, 12, 31)) #=> #<Date: 2024-01-21>
    def between(from, to)
      FFaker::Time.between(from, to).to_date
    end

    # Generates a random date up to `days` days in the past
    #
    # @example
    #   FFaker::Date.backward     #=> #<Date: 2026-11-26>
    #   FFaker::Date.backward(30) #=> #<Date: 2026-11-22>
    def backward(days = 365)
      from = ::Date.today - days
      to   = ::Date.today - 1

      between(from, to)
    end

    # Generates a random date up to `days` days in the future
    #
    # @example
    #   FFaker::Date.forward     #=> #<Date: 2027-09-23>
    #   FFaker::Date.forward(30) #=> #<Date: 2026-12-18>
    def forward(days = 365)
      from = ::Date.today + 1
      to   = ::Date.today + days

      between(from, to)
    end

    # Random birthday date (maximum age between 18 and 65)
    # Keyword arguments: min_age, max_age
    #
    # @example
    #   FFaker::Date.birthday                           #=> #<Date: 1996-06-13>
    #   FFaker::Date.birthday(min_age: 20, max_age: 30) #=> #<Date: 2006-01-03>
    def birthday(min_age: 18, max_age: 65)
      from = ::Date.today.prev_year(max_age + 1).next_day
      to = ::Date.today.prev_year(min_age)

      between(from, to)
    end
  end
end
