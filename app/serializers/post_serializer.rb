require "jsonapi/serializer"

class PostSerializer
  include JSONAPI::Serializer

  set_type :post
  attributes :id, :title, :content, :created_at, :updated_at, :user_id
  belongs_to :user

  link :self do |post|
    Rails.application.routes.url_helpers.post_url(post.id, only_path: true)
  end
end
