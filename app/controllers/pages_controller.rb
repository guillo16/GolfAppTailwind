class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: :home
  def home
    @courses = Course.last(8)
    @pagy, @posts = pagy(Post.order(created_at: :desc))
  end
end
