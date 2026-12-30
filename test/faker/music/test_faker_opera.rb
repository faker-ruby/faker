# frozen_string_literal: true

require_relative '../../test_helper'

class TestFakerOpera < Test::Unit::TestCase
  def setup
    @tester = Faker::Music::Opera
  end

  def test_verdi
    assert_match(/\w+/i, @tester.verdi)
  end

  def test_rossini
    assert_match(/\w+/i, @tester.rossini)
  end

  def test_donizetti
    assert_match(/\w+/i, @tester.donizetti)
  end

  def test_bellini
    assert_match(/\w+/i, @tester.bellini)
  end

  def test_mozart
    expected = Faker::Base.translate('faker.opera.italian.by_wolfgang_amadeus_mozart') +
               Faker::Base.translate('faker.opera.german.by_wolfgang_amadeus_mozart')

    assert_includes expected, @tester.mozart
  end

  def test_mozart_with_single_entry_custom_locales
    with_custom_locale(
      :opera_mozart_single_both,
      faker: {
        opera: {
          italian: { by_wolfgang_amadeus_mozart: ['Don Giovanni'] },
          german: { by_wolfgang_amadeus_mozart: ['Die Zauberflöte'] }
        }
      }
    ) do
      assert_includes ['Don Giovanni', 'Die Zauberflöte'], @tester.mozart
    end

    with_custom_locale(
      :opera_mozart_single_italian,
      faker: {
        opera: {
          italian: { by_wolfgang_amadeus_mozart: ['Don Giovanni'] }
        }
      }
    ) do
      expected = ['Don Giovanni'] + Faker::Base.translate('faker.opera.german.by_wolfgang_amadeus_mozart')

      assert_includes expected, @tester.mozart
    end
  end

  def test_mozart_italian
    assert_match(/\w+/i, @tester.mozart_italian)
  end

  def test_mozart_german
    assert_match(/\w+/i, @tester.mozart_german)
  end

  def test_gluck
    expected = Faker::Base.translate('faker.opera.italian.by_christoph_willibald_gluck') +
               Faker::Base.translate('faker.opera.french.by_christoph_willibald_gluck')

    assert_includes expected, @tester.gluck
  end

  def test_gluck_with_single_entry_custom_locales
    with_custom_locale(
      :opera_gluck_single_both,
      faker: {
        opera: {
          italian: { by_christoph_willibald_gluck: ['Orfeo ed Euridice'] },
          french: { by_christoph_willibald_gluck: ['Armide'] }
        }
      }
    ) do
      assert_includes ['Orfeo ed Euridice', 'Armide'], @tester.gluck
    end

    with_custom_locale(
      :opera_gluck_single_italian,
      faker: {
        opera: {
          italian: { by_christoph_willibald_gluck: ['Orfeo ed Euridice'] }
        }
      }
    ) do
      expected = ['Orfeo ed Euridice'] + Faker::Base.translate('faker.opera.french.by_christoph_willibald_gluck')

      assert_includes expected, @tester.gluck
    end
  end

  def test_gluck_italian
    assert_match(/\w+/i, @tester.gluck_italian)
  end

  def test_gluck_french
    assert_match(/\w+/i, @tester.gluck_french)
  end

  def test_beethoven
    assert_match(/\w+/i, @tester.beethoven)
  end

  def test_weber
    assert_match(/\w+/i, @tester.weber)
  end

  def test_strauss
    assert_match(/\w+/i, @tester.strauss)
  end

  def test_wagner
    assert_match(/\w+/i, @tester.wagner)
  end

  def test_schumann
    assert_match(/\w+/i, @tester.schumann)
  end

  def test_schubert
    assert_match(/\w+/i, @tester.schubert)
  end

  def test_berg
    assert_match(/\w+/i, @tester.berg)
  end

  def test_ravel
    assert_match(/\w+/i, @tester.ravel)
  end

  def test_berlioz
    assert_match(/\w+/i, @tester.berlioz)
  end

  def test_bizet
    assert_match(/\w+/i, @tester.bizet)
  end

  def test_gounod
    assert_match(/\w+/i, @tester.gounod)
  end

  def test_saint_saens
    assert_match(/\w+/i, @tester.saint_saens)
  end

  private

  def with_custom_locale(locale, translations, &)
    old_locales = I18n.config.available_locales
    I18n.config.available_locales += [locale]
    I18n.backend.store_translations(locale, translations)
    Faker::Base.with_locale(locale, &)
  ensure
    I18n.config.available_locales = old_locales
  end
end
