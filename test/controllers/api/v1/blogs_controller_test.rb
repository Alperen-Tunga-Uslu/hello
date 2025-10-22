require "test_helper"

class Api::V1::BlogsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @api_v1_blog = api_v1_blogs(:one)
  end

  test "should get index" do
    get api_v1_blogs_url, as: :json
    assert_response :success
  end

  test "should create api_v1_blog" do
    assert_difference("Api::V1::Blog.count") do
      post api_v1_blogs_url, params: { api_v1_blog: { name: @api_v1_blog.name } }, as: :json
    end

    assert_response :created
  end

  test "should show api_v1_blog" do
    get api_v1_blog_url(@api_v1_blog), as: :json
    assert_response :success
  end

  test "should update api_v1_blog" do
    patch api_v1_blog_url(@api_v1_blog), params: { api_v1_blog: { name: @api_v1_blog.name } }, as: :json
    assert_response :success
  end

  test "should destroy api_v1_blog" do
    assert_difference("Api::V1::Blog.count", -1) do
      delete api_v1_blog_url(@api_v1_blog), as: :json
    end

    assert_response :no_content
  end
end
