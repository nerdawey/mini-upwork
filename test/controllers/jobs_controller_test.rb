require "test_helper"

class JobsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @client = users(:client_one)
    @freelancer = users(:freelancer_one)
    @job = jobs(:web_dev_job)
  end

  test "should get index" do
    get jobs_url
    assert_response :success
  end

  test "should get show" do
    get job_url(@job)
    assert_response :success
  end

  test "should get new when signed in as client" do
    sign_in @client
    get new_job_url
    assert_response :success
  end

  test "should not get new when signed in as freelancer" do
    sign_in @freelancer
    get new_job_url
    assert_redirected_to root_url
  end

  test "should not get new when not signed in" do
    get new_job_url
    assert_redirected_to new_user_session_url
  end

  test "should create job when signed in as client" do
    sign_in @client
    assert_difference("Job.count") do
      post jobs_url, params: {
        job: {
          title: "New Job",
          description: "Job Description",
          category: "Web Development",
          budget: 3000.00,
          status: "open"
        }
      }
    end
    assert_redirected_to job_url(Job.last)
  end

  test "should not create job when signed in as freelancer" do
    sign_in @freelancer
    assert_no_difference("Job.count") do
      post jobs_url, params: {
        job: {
          title: "New Job",
          description: "Job Description",
          category: "Web Development",
          budget: 3000.00,
          status: "open"
        }
      }
    end
    assert_redirected_to root_url
  end

  test "should not create job with invalid attributes" do
    sign_in @client
    assert_no_difference("Job.count") do
      post jobs_url, params: {
        job: {
          title: "",
          description: "",
          status: "open"
        }
      }
    end
    assert_response :unprocessable_entity
  end

  test "should get edit when signed in as job owner" do
    sign_in @client
    get edit_job_url(@job)
    assert_response :success
  end

  test "should not get edit when signed in as different client" do
    other_client = users(:client_two)
    sign_in other_client
    get edit_job_url(@job)
    assert_redirected_to root_url
  end

  test "should update job when signed in as job owner" do
    sign_in @client
    patch job_url(@job), params: {
      job: {
        title: "Updated Title"
      }
    }
    assert_redirected_to job_url(@job)
    @job.reload
    assert_equal "Updated Title", @job.title
  end

  test "should not update job when signed in as different client" do
    other_client = users(:client_two)
    sign_in other_client
    original_title = @job.title
    patch job_url(@job), params: {
      job: {
        title: "Hacked Title"
      }
    }
    assert_redirected_to root_url
    @job.reload
    assert_equal original_title, @job.title
  end

  test "should destroy job when signed in as job owner" do
    sign_in @client
    assert_difference("Job.count", -1) do
      delete job_url(@job)
    end
    assert_redirected_to jobs_url
  end

  test "should not destroy job when signed in as different client" do
    other_client = users(:client_two)
    sign_in other_client
    assert_no_difference("Job.count") do
      delete job_url(@job)
    end
    assert_redirected_to root_url
  end
end
