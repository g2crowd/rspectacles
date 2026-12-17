require 'minitest/autorun'
require_relative '../lib/rspectacles/config'

class ConfigTest < Minitest::Test
  def setup
    @original_run_key = ENV['RSPECTACLES_RUN_KEY']
    @original_config = ENV['RSPECTACLES_CONFIG']
    ENV.delete('RSPECTACLES_CONFIG')
  end

  def teardown
    ENV['RSPECTACLES_RUN_KEY'] = @original_run_key
    ENV['RSPECTACLES_CONFIG'] = @original_config
  end

  def test_explicit_run_key_is_used
    ENV['RSPECTACLES_RUN_KEY'] = 'shared-build'

    assert_equal 'shared-build', RSpectacles::Config.new.last_run_primary_key
  end

  def test_missing_run_key_generates_distinct_keys
    ENV.delete('RSPECTACLES_RUN_KEY')

    first_key = RSpectacles::Config.new.last_run_primary_key
    second_key = RSpectacles::Config.new.last_run_primary_key

    assert_match(/\A[0-9a-f]{32}\z/, first_key)
    refute_equal first_key, second_key
  end
end
