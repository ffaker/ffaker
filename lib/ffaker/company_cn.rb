# frozen_string_literal: true

module FFaker
  # Generates Chinese company names.
  module CompanyCN
    extend ModuleUtils
    extend self

    TYPES = %w[科技 食品 电器 教育 咨询 网络].freeze
    SUFFIXES = %w[有限公司 公司].freeze

    # A company name.
    #
    # @return [String]
    # @example
    #   FFaker::CompanyCN.name #=> "志生咨询公司"
    def name
      "#{NameCN.first_name}#{type}#{suffix}"
    end

    # A line of business, such as "教育".
    #
    # @return [String]
    # @example
    #   FFaker::CompanyCN.type #=> "食品"
    def type
      fetch_sample(TYPES)
    end

    # A company suffix, such as "有限公司".
    #
    # @return [String]
    # @example
    #   FFaker::CompanyCN.suffix #=> "有限公司"
    def suffix
      fetch_sample(SUFFIXES)
    end
  end
end
