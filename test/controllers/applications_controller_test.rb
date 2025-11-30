require "test_helper"

class ApplicationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @client = users(:client_one)
    @freelancer = users(:freelancer_one)
    @job = jobs(:web_dev_job)
    @application = applications(:pending_application)
  end

  test "should get index for job applications when signed in as job owner" do
    sign_in @client
    get job_applications_url(@job)
    assert_response :success
  end

  test "should get index for user applications when signed in as freelancer" do
    sign_in @freelancer
    get applications_url
    assert_response :success
  end

  test "should get new when signed in as freelancer" do
    sign_in @freelancer
    get new_job_application_url(@job)
    assert_response :success
  end

  test "should not get new when signed in as client" do
    sign_in @client
    get new_job_application_url(@job)
    assert_redirected_to root_url
  end

  test "should create application when signed in as freelancer" do
    freelancer = users(:freelancer_two)
    sign_in freelancer
    job = jobs(:design_job)
    assert_difference("Application.count") do
      post job_applications_url(job), params: {
        application: {
          message: "I am very interested in this position",
          status: "pending"
        }
      }
    end
    assert_redirected_to job_path(job)
  end

  test "should not create application when signed in as client" do
    sign_in @client
    assert_no_difference("Application.count") do
      post job_applications_url(@job), params: {
        application: {
          message: "Test message",
          status: "pending"
        }
      }
    end
    assert_redirected_to root_url
  end

  test "should not create duplicate application" do
    sign_in @freelancer
    assert_no_difference("Application.count") do
      post job_applications_url(@job), params: {
        application: {
          message: "Another application",
          status: "pending"
        }
      }
    end
  end

  test "should get show when signed in as application owner" do
    sign_in @freelancer
    get application_url(@application)
    assert_response :success
  end

  test "should get show when signed in as job owner" do
    sign_in @client
    get application_url(@application)
    assert_response :success
  end

  test "should update application status when signed in as job owner" do
    sign_in @client
    patch job_application_url(@job, @application), params: {
      application: {
        status: "accepted"
      }
    }
    assert_redirected_to job_applications_path(@job)
    @application.reload
    assert_equal "accepted", @application.status
  end

  test "should not update application when signed in as different client" do
    other_client = users(:client_two)
    sign_in other_client
    original_status = @application.status
    patch job_application_url(@job, @application), params: {
      application: {
        status: "accepted"
      }
    }
    assert_redirected_to root_url
    @application.reload
    assert_equal original_status, @application.status
  end
end
