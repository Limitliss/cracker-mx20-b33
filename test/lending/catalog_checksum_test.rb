require 'minitest/autorun'
require_relative '../../lending/catalog'

class CatalogChecksumTest < Minitest::Test
  def test_weights_start_with_one_and_include_check_digit
    assert Catalog.checksum?('9780306406157'.freeze)
    assert Catalog.checksum?('1000000000009'.freeze)
    assert Catalog.checksum?('0100000000007'.freeze)
  end

  def test_rejects_invalid_checksums
    refute Catalog.checksum?('9780306406158'.freeze)
    refute Catalog.checksum?('1000000000003'.freeze)
    refute Catalog.checksum?('0100000000003'.freeze)
  end
end
