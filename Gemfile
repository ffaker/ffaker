# frozen_string_literal: true

source 'https://rubygems.org'

gemspec

group :development do
  gem 'benchmark'
  gem 'rake', '~> 13.0'
  gem 'yard'
end

group :development, :lint do
  gem 'rubocop'
  gem 'rubocop-minitest'
  gem 'rubocop-performance'
  gem 'rubocop-rake'
  gem 'rubocop-yard'
end

group :development, :test do
  gem 'minitest'
  gem 'simplecov', require: false
  gem 'simplecov-lcov', require: false
end
