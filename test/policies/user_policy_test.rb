require "test_helper"

class UserPolicyTest < ActiveSupport::TestCase
  setup do
    @user = users(:client_one)
    @other_user = users(:client_two)
  end

  test "show? should allow viewing own profile" do
    assert UserPolicy.new(@user, @user).show?
  end

  test "show? should not allow viewing other profiles" do
    assert_not UserPolicy.new(@user, @other_user).show?
  end

  test "show? should not allow viewing when not signed in" do
    assert_not UserPolicy.new(nil, @user).show?
  end

  test "scope should return all users" do
    scope = UserPolicy::Scope.new(@user, User).resolve
    assert_includes scope, @user
    assert_includes scope, @other_user
  end

  test "edit? should allow editing own profile" do
    assert UserPolicy.new(@user, @user).edit?
  end

  test "edit? should not allow editing other profiles" do
    assert_not UserPolicy.new(@user, @other_user).edit?
  end

  test "update? should allow updating own profile" do
    assert UserPolicy.new(@user, @user).update?
  end

  test "update? should not allow updating other profiles" do
    assert_not UserPolicy.new(@user, @other_user).update?
  end
end
