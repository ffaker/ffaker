# frozen_string_literal: true

module FFaker
  # Generates email addresses, user names, domains, URLs and other internet data.
  module Internet
    extend ModuleUtils
    extend self

    BYTE = Array('0'..'255').freeze
    HOSTS = %w[gmail.com yahoo.com hotmail.com].freeze
    DISPOSABLE_HOSTS = %w[
      mailinator.com suremail.info spamherelots.com binkmail.com safetymail.info
    ].freeze
    DOMAIN_SUFFIXES = %w[co.uk com us ca biz info name].freeze
    SAFE_DOMAIN_SUFFIXES = %w[org com net].freeze
    SLUG_DELIMITERS = %w[- _ .].freeze
    MAC_LIMIT = 281_474_976_710_655

    # An email address.
    #
    # @param name [String, nil] A name to build the user name from. When nil, a random name is used.
    # @return [String]
    # @example
    #   FFaker::Internet.email               #=> "iluminada_larkin@trantow.ca"
    #   FFaker::Internet.email('Lisa Kunde') #=> "kunde.lisa@fritschjaskolski.co.uk"
    def email(name = nil)
      [user_name(name), domain_name].join('@')
    end

    # returns an email address of an online disposable email service (like tempinbox.com).
    # you can really send an email to these addresses an access it by going to the
    # service web pages.
    #
    # @example
    #   FFaker::Internet.disposable_email               #=> "octavio_schamberger@mailinator.com"
    #   FFaker::Internet.disposable_email('Lisa Kunde') #=> "lisa.kunde@mailinator.com"
    def disposable_email(name = nil)
      [user_name(name), fetch_sample(DISPOSABLE_HOSTS)].join('@')
    end

    # An email address at a free email provider.
    #
    # @param name [String, nil] A name to build the user name from. When nil, a random name is used.
    # @return [String]
    # @example
    #   FFaker::Internet.free_email #=> "alexandra@yahoo.com"
    def free_email(name = nil)
      [user_name(name), fetch_sample(HOSTS)].join('@')
    end

    # An email address at example.com, example.net or example.org, which never delivers.
    #
    # @param name [String, nil] A name to build the user name from. When nil, a random name is used.
    # @return [String]
    # @example
    #   FFaker::Internet.safe_email #=> "lura@example.com"
    def safe_email(name = nil)
      [user_name(name), fetch_sample(SAFE_DOMAIN_SUFFIXES)].join('@example.')
    end

    # A user name, built from a name.
    #
    # @param name [String, nil] A name to build the user name from. When nil, a random name is used.
    # @return [String]
    # @example
    #   FFaker::Internet.user_name               #=> "lois.lowe"
    #   FFaker::Internet.user_name('Lisa Kunde') #=> "kunde_lisa"
    def user_name(name = nil)
      return shuffle(name.split).join(fetch_sample(%w[. _])).downcase if name

      return sanitize(Name.first_name) if rand(0..1).zero?

      [sanitize(Name.first_name), sanitize(Name.last_name)].join(fetch_sample(%w[. _]))
    end

    # A domain name.
    #
    # @return [String]
    # @example
    #   FFaker::Internet.domain_name #=> "price.com"
    def domain_name
      [domain_word, domain_suffix, 'test'].join('.')
    end

    # The second-level part of a domain name, built from a company name.
    #
    # @return [String]
    # @example
    #   FFaker::Internet.domain_word #=> "gerhold"
    def domain_word
      sanitize(Company.name.split.first)
    end

    # A top-level domain, without the leading dot.
    #
    # @return [String]
    # @example
    #   FFaker::Internet.domain_suffix #=> "ca"
    def domain_suffix
      fetch_sample(DOMAIN_SUFFIXES)
    end

    # A URI with the given scheme and a random domain.
    #
    # @param protocol [String] The URI scheme, such as "ftp" or "https".
    # @return [String]
    # @example
    #   FFaker::Internet.uri('ftp') #=> "ftp://ullrich.co.uk"
    def uri(protocol)
      [protocol, domain_name].join('://')
    end

    # An HTTP URL with a random domain.
    #
    # @return [String]
    # @example
    #   FFaker::Internet.http_url #=> "http://rowe.ca"
    def http_url
      uri('http')
    end

    # An IPv4 address.
    #
    # @return [String]
    # @example
    #   FFaker::Internet.ip_v4_address #=> "206.196.132.208"
    def ip_v4_address
      (1..4).map { fetch_sample(BYTE) }.join('.')
    end

    # A URL slug.
    #
    # @param words [String, nil] Text to turn into a slug. When nil, two random words are used.
    # @param glue [String, nil] Separator between words. When nil, one of ".", "-" or "_" is picked.
    # @return [String]
    # @example
    #   FFaker::Internet.slug                     #=> "eaque-eligendi"
    #   FFaker::Internet.slug('Hello World', '-') #=> "hello-world"
    def slug(words = nil, glue = nil)
      words ||= Lorem.words(2).join(' ')
      glue ||= fetch_sample(SLUG_DELIMITERS)
      words.downcase.gsub(/[^a-z0-9]+/, glue)
    end

    # A password of word characters.
    #
    # @param min_length [Integer] Shortest length.
    # @param max_length [Integer] Longest length.
    # @return [String]
    # @example
    #   FFaker::Internet.password         #=> "XgkPZ0ApZsc3N42r"
    #   FFaker::Internet.password(12, 12) #=> "Z5X7ZAfbWsmn"
    def password(min_length = 8, max_length = 16)
      length = min_length > max_length ? min_length : fetch_sample(min_length..max_length)
      String.from_regexp(/\w{#{length}}/)
    end

    # A MAC address.
    #
    # @param delimiter [String] Separator between octets.
    # @return [String]
    # @example
    #   FFaker::Internet.mac      #=> "8e:87:16:71:f8:04"
    #   FFaker::Internet.mac('-') #=> "01-58-15-fc-f7-a0"
    def mac(delimiter = ':')
      rand(0...MAC_LIMIT).to_s(16).rjust(12, '0').scan(/.{2}/).join(delimiter)
    end

    private

    def sanitize(string)
      string.gsub(/\W/, '').downcase
    end
  end
end
