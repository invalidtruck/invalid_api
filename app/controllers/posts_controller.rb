include Rails.application.routes.url_helpers
class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post, only: [ :update, :show, :destroy ]
  def index
    posts = current_user.posts.all
    render json: PostSerializer.new(posts).serializable_hash
  end
  def show
    render json: PostSerializer.new(@post).serializable_hash
  end
  def create
      post = current_user.posts.new(post_params)
      if post.save
        NotificationService.send_email(
          to: current_user.email,
          subject: "New Post Created",
          body: "Your post '#{post.title}' has been successfully created."
        )
        render json: PostSerializer.new(post).serializable_hash, status: :created
      else
        render json: { errors: post.errors }, status: :unprocessable_entity
      end
  end
  def update
    if @post.update(post_params)
    render json: PostSerializer.new(@post).serializable_hash
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end
  def destroy
    @post.destroy
    head :no_content
  end

  private
    def serializer_options
      { serialization_context: { url_options: request.url_options } }
    end

    def set_post
      @post = current_user.posts.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Post not found" }, status: :not_found
    end

    def post_params
      params.require(:post).permit(:title, :content)
    end
end
