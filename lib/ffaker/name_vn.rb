# frozen_string_literal: true

module FFaker
  # Generates Vietnamese names.
  module NameVN
    extend ModuleUtils
    extend self

    # A middle name, first name and last name, in that order.
    #
    # @return [String]
    # @example
    #   FFaker::NameVN.name #=> "Toàn Thị Đào"
    def name
      "#{middle_name} #{first_name} #{last_name}"
    end

    # A given name.
    #
    # @return [String]
    # @example
    #   FFaker::NameVN.first_name #=> "Công"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A family name.
    #
    # @return [String]
    # @example
    #   FFaker::NameVN.last_name #=> "Vũ"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A middle name.
    #
    # @return [String]
    # @example
    #   FFaker::NameVN.middle_name #=> "Liêm"
    def middle_name
      fetch_sample(MIDDLE_NAMES)
    end

    # A last name, middle name and first name, in that order.
    #
    # @return [String]
    # @example
    #   FFaker::NameVN.last_first #=> "Tiêu Văn Hữu"
    def last_first
      "#{last_name} #{middle_name} #{first_name}"
    end
  end
end
