require "test_helper"

class AirlinesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get airlines_index_url
    assert_response :success
  end

  test "should get details" do
    get airlines_details_url
    assert_response :success
  end
end
