# frozen_string_literal: true

module FFaker
  module Tweet
    extend ModuleUtils
    extend self

    # Options
    # num_hashtags:   How many hashtags (default: (skewed (40%) 1-4))
    # num_mentions:   How many mentions (default: (skewed (20% 1-2))
    # reply:          Add reply? (default: (random 10%)
    # body_length:    Target length (rand(20..140)) (will be <= target)
    def tweet(args = {})
      options = default_tweet_options.merge(args)

      reply = options[:reply] ? "#{mention} " : ''
      suffix = tweet_suffix(options[:num_mentions], options[:num_hashtags])
      remaining = [options[:body_length], 140 - (reply.size + suffix.size)].min

      "#{reply}#{body(remaining)}#{suffix}"
    end

    def mention
      "@#{FFaker::Internet.user_name}"
    end

    def mentions(num = 2)
      mention_names = []
      num.times { mention_names << mention }
      mention_names.join(' ')
    end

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
