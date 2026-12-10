# frozen_string_literal: true

require_relative 'helper'

class TestFakerInternetSE < Minitest::Test
  include DeterministicHelper

  assert_methods_are_deterministic(
    FFaker::InternetSE,
    :email, :free_email, :safe_email, :disposable_email,
    :user_name, :domain_name, :domain_word, :domain_suffix,
    :http_url, :ip_v4_address, :password, :slug
  )

  def setup
    @tester = FFaker::InternetSE
  end

  def test_email
    assert_match(/.+@.+\.\w+/, @tester.email)
  end

  def test_email_frozen
    refute_predicate @tester.email, :frozen?
  end

  def test_disposable_email
    assert_match(/.+@(mailinator\.com|suremail\.info|spamherelots\.com|binkmail\.com|safetymail\.info)/,
                 @tester.disposable_email)
  end

  def test_free_email
    email = @tester.free_email

    assert_match(/.+@(gmail\.com|hotmail\.com|yahoo\.com|spray\.se|passagen\.se)/, email,
                 "mail: #{email} does not match")
  end

  def test_login_user_name
    assert_match(/[a-z]+((_|)[a-z]+)?/, @tester.login_user_name)
  end

  def test_user_name
    assert_match(/[a-z]+((_|\.)[a-z]+)?/, @tester.user_name)
  end

  def test_user_name_with_arg
    assert_match(/(joel(_|\.)larsson|larsson(_|\.)joel)/, @tester.user_name('joel larsson'))
    assert_deterministic { @tester.user_name('joel larsson') }
  end

  def test_domain_name
    assert_match(/\w+\.\w+/, @tester.domain_name)
  end

  def test_domain_word
    assert_match(/^\w+$/, @tester.domain_word)
  end

  def test_domain_suffix
    assert_match(/^\w+(\.\w+)?/, @tester.domain_suffix)
  end

  def test_uri
    assert_match %r{^ftp://.+}, @tester.uri('ftp')
    assert_match %r{^http://.+}, @tester.uri('http')
    assert_match %r{^https://.+}, @tester.uri('https')
  end

  def test_http_url
    assert_match %r{^http://.+}, @tester.http_url
  end

  def test_ip_v4_address
    assert_match(/\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}/, @tester.ip_v4_address)
  end

  def test_slug
    assert_match(/^[a-z]+(_|\.|-)[a-z]+$/, @tester.slug)
  end
end
