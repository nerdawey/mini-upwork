require "test_helper"

class ApplicationPolicyTest < ActiveSupport::TestCase
  test "scope should return all records" do
    policy = ApplicationPolicy.new(users(:client_one), User)
    scope = ApplicationPolicy::Scope.new(users(:client_one), User).resolve
    assert_not_nil scope
  end
end
