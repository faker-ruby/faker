# frozen_string_literal: true

require_relative 'test_helper'

class TestEnPakLocale < Test::Unit::TestCase
  def setup
    @previous_locale = Faker::Config.locale
    Faker::Config.locale = 'en-PAK'
  end

  def teardown
    Faker::Config.locale = @previous_locale
  end

  def test_en_pak_methods
    assert_kind_of String, Faker::Address.state
    assert_kind_of String, Faker::Address.state_abbr
    assert_kind_of String, Faker::Address.default_country
    assert_kind_of String, Faker::Address.default_time_zone
    assert_kind_of String, Faker::Address.postcode
    assert_match(/\A(Pakistan|Islamic Republic of Pakistan)\z/, Faker::Address.default_country)
  end

  def test_en_pak_address_methods
    assert_kind_of String, Faker::Address.city
    assert_kind_of String, Faker::Address.street_name
    assert_kind_of String, Faker::Address.street_address
    assert_kind_of String, Faker::Address.secondary_address
    assert_kind_of String, Faker::Address.building_number
    assert_kind_of String, Faker::Address.full_address
    assert_match(/\A[1-9]\d{4}\z/, Faker::Address.postcode)
    assert_includes Faker::Base.fetch_all('address.city'), Faker::Address.city
    assert_match(/(Road|Street|Avenue|Boulevard|Lane|Bazaar|Chowk|Colony|Town|Block|Park|Gardens)\z/, Faker::Address.street_name)
  end

  def test_en_pak_postcode_is_five_digits
    100.times { assert_match(/\A\d{5}\z/, Faker::Address.zip_code) }
  end

  def test_en_pak_company_methods
    assert_kind_of String, Faker::Company.suffix
  end

  def test_en_pak_internet_methods
    assert_kind_of String, Faker::Internet.email
    assert_kind_of String, Faker::Internet.domain_suffix
  end

  def test_en_pak_name_methods
    assert_kind_of String, Faker::Name.first_name
    assert_kind_of String, Faker::Name.last_name
    assert_kind_of String, Faker::Name.name_with_middle
  end

  def test_en_pak_cell_phone_is_valid
    mobile = Faker::PhoneNumber.cell_phone

    assert_match(/03\d{2}\d{7}/, mobile)
  end
end
