require 'minitest/autorun'
require_relative '../../lending/loans'

class LoansRemindTest < Minitest::Test
  def test_never_reminds_on_or_before_checkout
    [1, 3, 7].each do |interval|
      refute Loans.remind?(10, 10, interval)
      refute Loans.remind?(10, 10 - interval, interval)
    end
    refute Loans.remind?(0, 0, 1)
  end

  def test_reminds_only_at_positive_interval_multiples
    assert Loans.remind?(10, 13, 3)
    assert Loans.remind?(10, 16, 3)
    refute Loans.remind?(10, 11, 3)
    refute Loans.remind?(10, 14, 3)
    assert Loans.remind?(0, 1, 1)
  end
end
