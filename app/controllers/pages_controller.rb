class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: :home
  def home
    @pagy, @courses = pagy(Course.order(created_at: :desc))
  end
end
