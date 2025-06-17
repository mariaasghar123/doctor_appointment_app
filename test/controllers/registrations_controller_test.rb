require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "should get selection" do
    get registrations_selection_url
    assert_response :success
  end
end
