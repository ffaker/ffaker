# frozen_string_literal: true

require 'date'

module FFaker
  module Time
    extend ModuleUtils
    extend self

    MONTHS = %w[
      January February March April May June July August September October November December
    ].freeze
    DAYS_OF_WEEK = %w[Monday Tuesday Wednesday Thursday Friday Saturday Sunday].freeze

    def month
      fetch_sample(MONTHS)
    end

    def day_of_week(options = {})
      fetch_sample(DAYS_OF_WEEK)[0..(options[:long] ? 10 : 2)]
    end

    def datetime(params = {})
      start = random_datetime(params)
      return start unless params[:series]

      params[:series].each_with_object([start]) do |some_time_after, series|
        series << (series.last + (rand * some_time_after).ceil)
      end
    end

    def date(params = {})
      datetime(params).to_date
    end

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
