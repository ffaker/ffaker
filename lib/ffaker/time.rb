# frozen_string_literal: true

require 'date'

module FFaker
  # Generates months, weekdays, dates and times.
  module Time
    extend ModuleUtils
    extend self

    MONTHS = %w[
      January February March April May June July August September October November December
    ].freeze
    DAYS_OF_WEEK = %w[Monday Tuesday Wednesday Thursday Friday Saturday Sunday].freeze

    # A month name.
    #
    # @return [String]
    # @example
    #   FFaker::Time.month #=> "March"
    def month
      fetch_sample(MONTHS)
    end

    # A weekday name.
    #
    # @param options [Hash] Options.
    # @option options [Boolean] :long Return the full name instead of the three-letter abbreviation.
    # @return [String]
    # @example
    #   FFaker::Time.day_of_week             #=> "Thu"
    #   FFaker::Time.day_of_week(long: true) #=> "Friday"
    def day_of_week(options = {})
      fetch_sample(DAYS_OF_WEEK)[0..(options[:long] ? 10 : 2)]
    end

    # A random date and time, or a series of increasing ones.
    #
    # @param params [Hash] Options.
    # @option params [Integer] :year_range Number of years the date can fall in. Defaults to 5.
    # @option params [Integer] :year_latest Years before now that the range ends. Defaults to 0.
    # @option params [Integer] :hours Fixed hour of the day.
    # @option params [Integer] :minutes Fixed minute of the hour.
    # @option params [Array<Numeric>] :series Return an array instead: the first time, then one more for each value,
    #   each up to that many days after the previous one.
    # @return [DateTime, Array<DateTime>]
    # @example
    #   FFaker::Time.datetime #=> #<DateTime: 2026-02-15T11:12:00+00:00>
    #   FFaker::Time.datetime(year_range: 1, hours: 9, minutes: 0) #=> #<DateTime: 2026-07-10T09:00:00+00:00>
    def datetime(params = {})
      start = random_datetime(params)
      return start unless params[:series]

      params[:series].each_with_object([start]) do |some_time_after, series|
        series << (series.last + (rand * some_time_after).ceil)
      end
    end

    # A random date. Takes the same options as {#datetime}, except :series.
    #
    # @param params [Hash] Options, as for {#datetime}.
    # @return [Date]
    # @example
    #   FFaker::Time.date #=> #<Date: 2025-09-09>
    def date(params = {})
      datetime(params).to_date
    end

    # A random time between two points.
    #
    # @param from [Time, Date, DateTime, String] Start of the range.
    # @param to [Time, Date, DateTime, String] End of the range.
    # @return [Time]
    # @raise [RuntimeError] if either value cannot be converted to a Time.
    # @example
    #   FFaker::Time.between('2024-01-01', '2024-12-31') #=> 2024-07-25 06:38:31 +0000
    def between(from, to)
      from_value = convert_to_time(from)
      to_value = convert_to_time(to)
      ::Time.at(from_value + (rand * (to_value.to_f - from_value.to_f)))
    end

    private

    def random_datetime(params)
      year = random_year(params[:year_range] || 5, params[:year_latest] || 0)
      month = rand(1..12)
      day = rand(1..::Date.new(year, month, -1).day)
      ::DateTime.new(year, month, day, params[:hours] || rand(0..23), params[:minutes] || rand(0..59))
    end

    def random_year(years_back, latest_year)
      (rand * years_back).ceil + (::DateTime.now.year - latest_year - years_back)
    end

    def convert_to_time(value)
      case value.class.name
      when 'String'
        DateTime.parse(value).to_time
      when 'Date', 'DateTime', 'ActiveSupport::TimeWithZone'
        value.to_time
      when 'Time'
        value
      else
        raise "FFaker cannot convert #{value.class} '#{value}' to Time"
      end
    end
  end
end
