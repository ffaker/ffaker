# frozen_string_literal: true

require 'openssl'

module FFaker
  # Generates cryptographic hash strings.
  module Crypto
    extend ModuleUtils
    extend self

    # The SHA-256 hex digest of random text.
    #
    # @return [String]
    # @example
    #   FFaker::Crypto.sha256 #=> "596b51a6ad69b70963988a2e626ce141e980e0a330944714e4013d58bf948775"
    def sha256
      OpenSSL::Digest::SHA256.hexdigest(Lorem.characters)
    end
  end
end
