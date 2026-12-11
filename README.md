# ffaker

[![Build Status](https://github.com/ffaker/ffaker/workflows/Test/badge.svg)](https://github.com/ffaker/ffaker/actions?query=workflow%3ATest)
[![Maintainability](https://qlty.sh/gh/ffaker/projects/ffaker/maintainability.svg)](https://qlty.sh/gh/ffaker/projects/ffaker)

[ffaker](https://rubygems.org/gems/ffaker) is a rewrite of [faker](https://rubygems.org/gems/faker).

Requires Ruby 3.3 or later.

## Usage

```ruby
require 'ffaker'

FFaker::Name.name       #=> "Christophe Bartell"
FFaker::Internet.email  #=> "kirsten.greenholt@corkeryfisher.info"
```

**[See more →](https://gemdocs.org/gems/ffaker/latest)**

## ffaker vs faker

The faker and ffaker APIs are mostly the same, although the API on ffaker keeps
diverging with its users additions. In general, the only difference is that you
need to:

    gem install ffaker

and then

    require 'ffaker'

### Bundler / Rails

Add the gem to your development and test groups:

```ruby
group :development, :test do
  gem 'ffaker'
end
```

and run `bundle install`, or do both in one step:

```sh
bundle add ffaker --group development,test
```

## Why ffaker?

ffaker is a fork of faker, and was initially written in an effort to speed up
a slow spec suite. Since those days faker has also been rewritten and the
"speed" factor is probably irrelevant now. Bear in mind, if your spec suite
is slow, chances are the generation of random data will probably not account
for much of the run time.

Nowadays the code bases have diverged enough to make the two projects truly
different: since ffaker creation, a lot of new API methods have been added
through the generous contributions of people all over the world.

Hopefully some day faker and ffaker will join forces!

## Questions and bug reports

Please open an [issue on GitHub](https://github.com/ffaker/ffaker/issues).

## Contributors

A lot of people have contributed to ffaker. Check [this list](https://github.com/ffaker/ffaker/graphs/contributors).

If you want to add new modules or localization data, use one of the
[directories for data files](https://github.com/ffaker/ffaker/tree/main/lib/ffaker/data)
(or create a new one!).

`const_missing` is
[overridden](https://github.com/ffaker/ffaker/blob/main/lib/ffaker/utils/module_utils.rb)
for FFaker modules, so if you try to use a constant that is not defined
in the module, the override will look for a data file matching the name of
the constant. E.g.: the first time someone accesses `FFaker::Name::LAST_NAMES`,
a const of that name will be set with data from `lib/ffaker/data/name/last_names`
(one value per line).

## Using the same random seed as your tests

To get repeatable results in Minitest or Rspec, follow [these instructions](RANDOM.md#using-the-same-random-seed-as-your-tests).

## Unique values

You can ensure unique values are generated using the `unique` method. `ffaker` will retry the generation
until an unique value if found.

Example:
```ruby
FFaker::Name.unique.name # ensures an unique value is returned for FFaker::Name
```

If an unique value cannot be generated within a maximum limit of retries for a generator
a `FFaker::UniqueUtils::RetryLimitExceeded` error will be raised.

You can prevent exceeding the limit by clearing the record of used values (e.g. between tests):
```ruby
FFaker::Name.unique.clear # clears the used values for FFaker::Name
FFaker::UniqueUtils.clear # clears the used values for all generators
```

## Conditional values

You can filter generated values using the `retry_until` method with a block. `ffaker` will retry the generation
until the block condition is satisfied.

Example:
```ruby
FFaker::Name.retry_until { |str| str.size > 2 }.first_name # returns a first name longer than 2 characters
```

If a matching value cannot be generated within the retry limit,
a `FFaker::RetryUtils::RetryLimitExceeded` error will be raised.

You can pass a custom retry limit using the `limit:` keyword argument:
```ruby
FFaker::Name.retry_until(limit: 100) { |str| str.include?(' ') }.name
```

## TODO

* Put all modules under their respective languages (E.G. EducationUS instead of just Education)

## Note on Patches/Pull Requests

* Fork the project.
* Make your feature addition or bug fix.
* Add tests for it. This is important so I don't break it in a future version unintentionally.
   * To run all the tests: `bundle exec rake test`
   * To run a single test: `bundle exec rake test TEST=test/test_lorem_br.rb`
   * To lint: `bundle exec rake rubocop`
* Add a line describing your change under `## development` in `Changelog.md`.
* Do not bump the version or edit `REFERENCE.md`: the version is bumped on release
  and `REFERENCE.md` is regenerated automatically on `main`.
* Send a pull request. Bonus points for topic branches.

## Release

* Bump version in `lib/ffaker/version.rb`.
* In `Changelog.md`, rename `## development` to the new version and add a fresh `## development` section.
* Run `bundle exec rake release` on `main`. It builds the gem, commits, tags
  `v<major>.<minor>.<patch>` and pushes; the tag triggers the
  [Publish workflow](.github/workflows/publish.yml), which pushes the gem to RubyGems.

## Copyright

Copyright (c) 2013 Emmanuel Oga\
Copyright (c) 2007 Benjamin Curtis

See [LICENSE](LICENSE) for details (MIT).
