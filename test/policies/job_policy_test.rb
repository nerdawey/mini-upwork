require "test_helper"

class JobPolicyTest < ActiveSupport::TestCase
  setup do
    @client = users(:client_one)
    @other_client = users(:client_two)
    @freelancer = users(:freelancer_one)
    @job = jobs(:web_dev_job)
  end

  test "index? should allow everyone" do
    assert JobPolicy.new(nil, Job).index?
    assert JobPolicy.new(@client, Job).index?
    assert JobPolicy.new(@freelancer, Job).index?
  end

  test "show? should allow everyone" do
    assert JobPolicy.new(nil, @job).show?
    assert JobPolicy.new(@client, @job).show?
    assert JobPolicy.new(@freelancer, @job).show?
  end

  test "create? should allow clients only" do
    assert JobPolicy.new(@client, Job).create?
    assert_not JobPolicy.new(@freelancer, Job).create?
    assert_not JobPolicy.new(nil, Job).create?
  end

  test "new? should allow clients only" do
    assert JobPolicy.new(@client, Job).new?
    assert_not JobPolicy.new(@freelancer, Job).new?
    assert_not JobPolicy.new(nil, Job).new?
  end

  test "update? should allow job owner only" do
    assert JobPolicy.new(@client, @job).update?
    assert_not JobPolicy.new(@other_client, @job).update?
    assert_not JobPolicy.new(@freelancer, @job).update?
    assert_not JobPolicy.new(nil, @job).update?
  end

  test "edit? should allow job owner only" do
    assert JobPolicy.new(@client, @job).edit?
    assert_not JobPolicy.new(@other_client, @job).edit?
    assert_not JobPolicy.new(@freelancer, @job).edit?
    assert_not JobPolicy.new(nil, @job).edit?
  end

  test "destroy? should allow job owner only" do
    assert JobPolicy.new(@client, @job).destroy?
    assert_not JobPolicy.new(@other_client, @job).destroy?
    assert_not JobPolicy.new(@freelancer, @job).destroy?
    assert_not JobPolicy.new(nil, @job).destroy?
  end

  test "scope should return all jobs" do
    scope = JobPolicy::Scope.new(@client, Job).resolve
    assert_includes scope, @job
  end
end
