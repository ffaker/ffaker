# frozen_string_literal: true

require 'date'

module FFaker
  module IdentificationKR
    extend ModuleUtils
    extend self

    RRN_CHECKSUM_WEIGHTS = [2, 3, 4, 5, 6, 7, 8, 9, 2, 3, 4, 5].freeze
    private_constant :RRN_CHECKSUM_WEIGHTS

    # Resident Registration Number
    # http://ko.wikipedia.org/wiki/%EC%A3%BC%EB%AF%BC%EB%93%B1%EB%A1%9D%EB%B2%88%ED%98%B8
    def rrn
      birth = fetch_sample(::Date.new(1970, 1, 1)..::Date.new(1999, 12, 31)).strftime('%y%m%d')
      sex = fetch_sample([1, 2])
      loc = FFaker.numerify("#{fetch_sample(Array('00'..'95'))}###")
      digits = "#{birth}#{sex}#{loc}".chars.map(&:to_i)
      sum = digits.zip(RRN_CHECKSUM_WEIGHTS).sum { |digit, weight| digit * weight }
      checksum = (11 - (sum % 11)) % 10
      "#{birth}-#{sex}#{loc}#{checksum}"
    end
  end
end
