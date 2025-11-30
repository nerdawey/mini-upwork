require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:client_one)
  end

  test "should get show when signed in" do
    sign_in @user
    get profile_url
    assert_response :success
  end

  test "should not get show when not signed in" do
    get profile_url
    assert_redirected_to new_user_session_url
  end

  test "should only show own profile" do
    sign_in @user
    get profile_url
    assert_response :success
  end

  test "should get edit when signed in" do
    sign_in @user
    get edit_profile_url
    assert_response :success
  end

  test "should not get edit when not signed in" do
    get edit_profile_url
    assert_redirected_to new_user_session_url
  end

  test "should update profile when signed in" do
    sign_in @user
    patch profile_url, params: {
      user: {
        name: "John Doe",
        phone: "+1234567890",
        country: "United States"
      }
    }
    assert_redirected_to profile_url
    @user.reload
    assert_equal "John Doe", @user.name
    assert_equal "+1234567890", @user.phone
    assert_equal "United States", @user.country
  end

  test "should not update profile when not signed in" do
    patch profile_url, params: {
      user: {
        name: "John Doe"
      }
    }
    assert_redirected_to new_user_session_url
  end
end
