# frozen_string_literal: true

module FFaker
  # Generates file names, directories, extensions and MIME types.
  module Filesystem
    extend ModuleUtils
    extend self

    # A file extension, without the leading dot.
    #
    # @return [String]
    # @example
    #   FFaker::Filesystem.extension #=> "wav"
    def extension
      fetch_sample(EXTENSION)
    end

    # A MIME type.
    #
    # @return [String]
    # @example
    #   FFaker::Filesystem.mime_type #=> "multipart/encrypted"
    def mime_type
      fetch_sample(MIME_TYPE)
    end

    # A relative directory path of three words.
    #
    # @param directory_separator [String] Separator between directories.
    # @return [String]
    # @example
    #   FFaker::Filesystem.directory       #=> "vitae/est/repellendus"
    #   FFaker::Filesystem.directory('\\') #=> "modi\\repellat\\commodi"
    def directory(directory_separator = File::SEPARATOR)
      Lorem.words.join(directory_separator)
    end

    # A relative file path.
    #
    # @param args [Array] Deprecated positional form of the keyword arguments.
    # @param dir [String] Directory part.
    # @param name [String] File name without the extension.
    # @param ext [String] Extension without the leading dot.
    # @param directory_separator [String] Separator between the directory and the file name.
    # @return [String]
    # @example
    #   FFaker::Filesystem.file_name                         #=> "sit/ad/ratione/sapiente.mov"
    #   FFaker::Filesystem.file_name(dir: 'tmp', ext: 'txt') #=> "tmp/cum.txt"
    def file_name(
      *args,
      dir: directory, name: Lorem.word.downcase, ext: extension, directory_separator: File::SEPARATOR
    )
      if args.any?
        warn "Positional arguments for Filesystem##{__method__} are deprecated. Please use keyword arguments."
        dir = args[0]
        name = args[1] if args.size > 1
        ext = args[2] if args.size > 2
        directory_separator = args[3] if args.size > 3
      end

      "#{dir}#{directory_separator}#{name}.#{ext}"
    end
  end
end
