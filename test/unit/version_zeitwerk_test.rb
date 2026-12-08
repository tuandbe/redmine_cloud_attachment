# frozen_string_literal: true

# Plain Minitest: no Redmine helper needed (the old relative path never resolved,
# and `rescue nil` does not catch LoadError).
require 'minitest/autorun'

# Lightweight check without full Redmine test helper when run in isolation.
require_relative '../../lib/redmine_cloud_attachment/version'

class VersionZeitwerkContractTest < Minitest::Test
  def test_version_rb_defines_zeitwerk_constant
    assert defined?(RedmineCloudAttachment::Version)
    assert_equal '1.2.4', RedmineCloudAttachment::Version::STRING
    assert_equal RedmineCloudAttachment::Version::STRING, RedmineCloudAttachment::VERSION
  end
end
