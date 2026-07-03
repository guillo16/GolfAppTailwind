class PostsController < ApplicationController
  skip_before_action :authenticate_user!, only: %w(index show)
  before_action :set_posts, only: %w(show edit update destroy)
  def index
    @pagy, @posts = pagy(Post.order(created_at: :desc))
  end

  def show; end

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    @post.user = current_user
    if @post.save
      redirect_to post_path(@post)
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit; end

  def update
    if @post.update(post_params)
      redirect_to post_path(@post)
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path
  end

  private

  def set_posts
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :excerpt, :status, :published_at, :content, :photo)
  end
end
