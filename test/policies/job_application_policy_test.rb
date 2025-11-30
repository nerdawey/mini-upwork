require "test_helper"

class JobApplicationPolicyTest < ActiveSupport::TestCase
  setup do
    @client = users(:client_one)
    @other_client = users(:client_two)
    @freelancer = users(:freelancer_one)
    @other_freelancer = users(:freelancer_two)
    @job = jobs(:web_dev_job)
    @application = applications(:pending_application)
  end

  test "index? should allow signed in users" do
    assert JobApplicationPolicy.new(@client, Application).index?
    assert JobApplicationPolicy.new(@freelancer, Application).index?
    assert_not JobApplicationPolicy.new(nil, Application).index?
  end

  test "show? should allow application owner" do
    assert JobApplicationPolicy.new(@freelancer, @application).show?
  end

  test "show? should allow job owner" do
    assert JobApplicationPolicy.new(@client, @application).show?
  end

  test "show? should not allow other users" do
    assert_not JobApplicationPolicy.new(@other_freelancer, @application).show?
    assert_not JobApplicationPolicy.new(@other_client, @application).show?
    assert_not JobApplicationPolicy.new(nil, @application).show?
  end

  test "create? should allow freelancers only" do
    assert JobApplicationPolicy.new(@freelancer, Application).create?
    assert_not JobApplicationPolicy.new(@client, Application).create?
    assert_not JobApplicationPolicy.new(nil, Application).create?
  end

  test "new? should allow freelancers only" do
    assert JobApplicationPolicy.new(@freelancer, Application).new?
    assert_not JobApplicationPolicy.new(@client, Application).new?
    assert_not JobApplicationPolicy.new(nil, Application).new?
  end

  test "update? should allow job owner only" do
    assert JobApplicationPolicy.new(@client, @application).update?
    assert_not JobApplicationPolicy.new(@other_client, @application).update?
    assert_not JobApplicationPolicy.new(@freelancer, @application).update?
    assert_not JobApplicationPolicy.new(nil, @application).update?
  end

  test "edit? should allow job owner only" do
    assert JobApplicationPolicy.new(@client, @application).edit?
    assert_not JobApplicationPolicy.new(@other_client, @application).edit?
    assert_not JobApplicationPolicy.new(@freelancer, @application).edit?
    assert_not JobApplicationPolicy.new(nil, @application).edit?
  end

  test "destroy? should allow application owner only" do
    assert JobApplicationPolicy.new(@freelancer, @application).destroy?
    assert_not JobApplicationPolicy.new(@client, @application).destroy?
    assert_not JobApplicationPolicy.new(@other_freelancer, @application).destroy?
    assert_not JobApplicationPolicy.new(nil, @application).destroy?
  end

  test "scope should return job applications for clients" do
    scope = JobApplicationPolicy::Scope.new(@client, Application).resolve
    assert_includes scope, @application
  end

  test "scope should return own applications for freelancers" do
    scope = JobApplicationPolicy::Scope.new(@freelancer, Application).resolve
    assert_includes scope, @application
  end

  test "scope should return empty for nil user" do
    scope = JobApplicationPolicy::Scope.new(nil, Application).resolve
    assert_empty scope
  end
end
