# frozen_string_literal: true

module FFaker
  # Generates internet data with Swedish names and domains.
  module InternetSE
    include Internet

    extend ModuleUtils
    extend self

    BYTE = Array('0'..'255').freeze
    HOSTS = %w[gmail.com yahoo.com hotmail.com spray.se passagen.se].freeze
    DOMAIN_SUFFIXES = %w[se nu com].freeze
    DISPOSABLE_HOSTS = %w[
      mailinator.com suremail.info spamherelots.com binkmail.com safetymail.info
    ].freeze
    SLUG_DELIMITERS = %w[- _ .].freeze

    # An email address.
    #
    # @param name [String, nil] A name to build the user name from. When nil, a random name is used.
    # @return [String]
    # @example
    #   FFaker::InternetSE.email #=> "abdul@hayeshagenes.se"
    def email(name = nil)
      "#{user_name(name)}@#{domain_name}"
    end

    # Returns an email address of an online disposable email service
    # (like tempinbox.com). you can really send an email to these
    # addresses an access it by going to the service web pages.
    #
    # @example
    #   FFaker::InternetSE.disposable_email #=> "ernestinemina@suremail.info"
    def disposable_email(name = nil)
      "#{user_name(name)}@#{fetch_sample(DISPOSABLE_HOSTS)}"
    end

    # An email address at a free email provider.
    #
    # @param name [String, nil] A name to build the user name from. When nil, a random name is used.
    # @return [String]
    # @example
    #   FFaker::InternetSE.free_email #=> "dean@gmail.com"
    def free_email(name = nil)
      "#{user_name(name)}@#{fetch_sample(HOSTS)}"
    end

    # Used to fake login names were dot is not allowed
    #
    # @example
    #   FFaker::InternetSE.login_user_name #=> "ellsworth_walker"
    def login_user_name
      user_name.tr('.', '')
    end

    # Mostly used for email creation
    #
    # @example
    #   FFaker::InternetSE.user_name                  #=> "jonathon"
    #   FFaker::InternetSE.user_name('Anna Svensson') #=> "svensson.anna"
    def user_name(name = nil)
      return user_name_from_name(name) if name

      user_name_random
    end

    # A user name built from a first name, or a first and last name.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.user_name_random #=> "leif_tremblay"
    def user_name_random
      rand(0..1).zero? ? user_name_variant_short : user_name_variant_long
    end

    # A user name built from a first and last name.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.user_name_variant_long #=> "rosemariealita.bechtelar"
    def user_name_variant_long
      array_parts = [NameSE.first_name, NameSE.last_name]
      array_parts.map! { |word| word.gsub(/\W/, '') }
      join_to_user_name(array_parts)
    end

    # A user name built from a first name.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.user_name_variant_short #=> "neil"
    def user_name_variant_short
      array_parts = [NameSE.first_name]
      array_parts.map! { |word| word.gsub(/\W/, '') }
      join_to_user_name(array_parts)
    end

    # A user name built from the words of a name, in random order.
    #
    # @param name [String] A name.
    # @return [String]
    # @example
    #   FFaker::InternetSE.user_name_from_name('Anna Svensson') #=> "svensson_anna"
    def user_name_from_name(name)
      array_parts = shuffle(name.scan(/\w+/))
      join_to_user_name(array_parts)
    end

    # Joins name parts into a lowercase user name with "." or "_".
    #
    # @param array_parts [Array<String>] The parts to join.
    # @return [String]
    # @example
    #   FFaker::InternetSE.join_to_user_name(%w[Anna Svensson]) #=> "anna.svensson"
    def join_to_user_name(array_parts)
      join_char = fetch_sample(%w[. _])
      array_parts.map(&:downcase).join(join_char)
    end

    # A domain name.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.domain_name #=> "deckow.com"
    def domain_name
      "#{domain_word}.#{domain_suffix}"
    end

    # The second-level part of a domain name.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.domain_word #=> "hodkiewiczkuvalis"
    def domain_word
      company_name_single_word.tap do |dw|
        dw.gsub!(/\W/, '')
        dw.downcase!
      end
    end

    # A company name with its words joined by hyphens.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.company_name_single_word #=> "Friesen,"
    def company_name_single_word
      CompanySE.name.split.first
    end

    # A top-level domain, without the leading dot.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.domain_suffix #=> "se"
    def domain_suffix
      fetch_sample(DOMAIN_SUFFIXES)
    end

    # A URI with the given scheme and a random domain.
    #
    # @param protocol [String] The URI scheme, such as "ftp" or "https".
    # @return [String]
    # @example
    #   FFaker::InternetSE.uri('ftp') #=> "ftp://kihnoconnell.com"
    def uri(protocol)
      "#{protocol}://#{domain_name}"
    end

    # An HTTP URL.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.http_url #=> "http://lowe.com"
    def http_url
      uri('http')
    end

    # An IPv4 address.
    #
    # @return [String]
    # @example
    #   FFaker::InternetSE.ip_v4_address #=> "215.140.140.72"
    def ip_v4_address
      (1..4).map { fetch_sample(BYTE) }.join('.')
    end

    # A URL slug.
    #
    # @param words [String, nil] Text to turn into a slug. When nil, two random words are used.
    # @param glue [String, nil] Separator between words. When nil, one of ".", "-" or "_" is picked.
    # @return [String]
    # @example
    #   FFaker::InternetSE.slug                     #=> "nemo.consequatur"
    #   FFaker::InternetSE.slug('Hej Sverige', '-') #=> "hej-sverige"
    def slug(words = nil, glue = nil)
      glue ||= fetch_sample(SLUG_DELIMITERS)

      (words || FFaker::Lorem.words(2).join(' ')).gsub(' ', glue).downcase
    end
  end
end
