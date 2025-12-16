require "test_helper"

class AuthControllerTest < ActionDispatch::IntegrationTest
  test "should get role_selection_signup" do
    get auth_role_selection_signup_url
    assert_response :success
  end

  test "should get role_selection_login" do
    get auth_role_selection_login_url
    assert_response :success
  end
end
