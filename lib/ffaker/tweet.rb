# frozen_string_literal: true

module FFaker
  # Generates tweet-like text with mentions and hashtags.
  module Tweet
    extend ModuleUtils
    extend self

    # Options
    # num_hashtags:   How many hashtags (default: (skewed (40%) 1-4))
    # num_mentions:   How many mentions (default: (skewed (20% 1-2))
    # reply:          Add reply? (default: (random 10%)
    # body_length:    Target length (rand(20..140)) (will be <= target)
    #
    # @example
    #   FFaker::Tweet.tweet
    #   #=> "Adipisci asperiores ipsa sunt eum quis atque corrupti esse. Cum ipsam.#pretty #lol #photo"
    #   FFaker::Tweet.tweet(num_hashtags: 1, body_length: 40)
    #   #=> "@cathy_pacocha Voluptatem reiciendis dolor fugit.@evie #fashion"
    def tweet(args = {})
      options = default_tweet_options.merge(args)

      reply = options[:reply] ? "#{mention} " : ''
      suffix = tweet_suffix(options[:num_mentions], options[:num_hashtags])
      remaining = [options[:body_length], 140 - (reply.size + suffix.size)].min

      "#{reply}#{body(remaining)}#{suffix}"
    end

    # A mention of a random user name.
    #
    # @return [String]
    # @example
    #   FFaker::Tweet.mention #=> "@melodie"
    def mention
      "@#{FFaker::Internet.user_name}"
    end

    # Mentions separated by spaces.
    #
    # @param num [Integer] Number of mentions.
    # @return [String]
    # @example
    #   FFaker::Tweet.mentions #=> "@kathey.quigley @leone_lebsack"
    def mentions(num = 2)
      mention_names = []
      num.times { mention_names << mention }
      mention_names.join(' ')
    end

    # Tweet text made of Lorem sentences, cut to the given length and ending in a period.
    #
    # @param required_length [Integer] Target length, at least 20.
    # @return [String]
    # @example
    #   FFaker::Tweet.body(60) #=> "Ullam in nihil fugit ea ab voluptas. Deleniti voluptate."
    def body(required_length = 140)
      required_length = [required_length, 20].max
      body = ''
      prefix = ''
      until body.size > required_length
        body += "#{prefix}#{FFaker::Lorem.sentence}"
        prefix = ' '
      end
      body[required_length - 1] = '#'
      body.gsub(/\s\S*\#.*$/, '.')
    end

    # Distinct hashtags separated by spaces.
    #
    # @param num_tags [Integer] Number of hashtags.
    # @return [String]
    # @example
    #   FFaker::Tweet.tags #=> "#prince #me"
    def tags(num_tags = 2)
      fetch_sample(HASHTAG, count: num_tags).join(' ')
    end

    private

    # Mentions (if any) followed by hashtags, appended after the tweet body.
    def tweet_suffix(num_mentions, num_hashtags)
      my_mentions = num_mentions.positive? ? "#{mentions(num_mentions)} " : ''
      "#{my_mentions}#{tags(num_hashtags)}"
    end

    def default_tweet_options
      {
        num_hashtags: [0, rand(-5..4)].max,
        num_mentions: [0, rand(-7..2)].max,
        reply: (rand(1..10) == 1),
        body_length: rand(20..140)
      }
    end
  end
end
