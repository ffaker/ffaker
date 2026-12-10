# frozen_string_literal: true

module FFaker
  # Generates YouTube video IDs and URLs.
  module Youtube
    extend ModuleUtils
    extend self

    # A watch URL, without the scheme.
    #
    # @return [String]
    # @example
    #   FFaker::Youtube.url #=> "www.youtube.com/watch?v=fLexgOxsZu0"
    def url
      "www.youtube.com/watch?v=#{video_id}"
    end

    # A short youtu.be URL, without the scheme.
    #
    # @return [String]
    # @example
    #   FFaker::Youtube.share_url #=> "youtu.be/RBumgq5yVrA"
    def share_url
      "youtu.be/#{video_id}"
    end

    # An embed URL, without the scheme.
    #
    # @return [String]
    # @example
    #   FFaker::Youtube.embed_url #=> "www.youtube.com/embed/HP-MbfHFUqs"
    def embed_url
      "www.youtube.com/embed/#{video_id}"
    end

    # An 11-character video ID.
    #
    # @return [String]
    # @example
    #   FFaker::Youtube.video_id #=> "TapXs54Ah3E"
    def video_id
      fetch_sample(VIDEO_IDS)
    end
  end
end
