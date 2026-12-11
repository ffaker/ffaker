# frozen_string_literal: true

require 'date'

module FFaker
  # Generates South Korean resident registration numbers.
  module IdentificationKR
    extend ModuleUtils
    extend self

    RRN_CHECKSUM_WEIGHTS = [2, 3, 4, 5, 6, 7, 8, 9, 2, 3, 4, 5].freeze
    private_constant :RRN_CHECKSUM_WEIGHTS

    # Resident Registration Number
    # http://ko.wikipedia.org/wiki/%EC%A3%BC%EB%AF%BC%EB%93%B1%EB%A1%9D%EB%B2%88%ED%98%B8
    #
    # @example
    #   FFaker::IdentificationKR.rrn #=> "891018-1958559"
    def rrn
      birth = fetch_sample(::Date.new(1970, 1, 1)..::Date.new(1999, 12, 31)).strftime('%y%m%d')
      sex = fetch_sample([1, 2])
      loc = FFaker.numerify("#{fetch_sample(Array('00'..'95'))}###")
      "#{birth}-#{sex}#{loc}#{rrn_check_digit("#{birth}#{sex}#{loc}")}"
    end

    private

    def rrn_check_digit(number)
      sum = number.chars.map(&:to_i).zip(RRN_CHECKSUM_WEIGHTS).sum { |digit, weight| digit * weight }
      (11 - (sum % 11)) % 10
    end
  end
end
