class CoursesController < ApplicationController
  skip_before_action :authenticate_user!, only: :index
  before_action :set_courses, only: %w(show edit update destroy)
  def index
    @pagy, @courses = pagy(Course.order(created_at: :desc))
  end

  def show
    @selected_date = params[:date]&.to_date || Date.today
    @slots         = @course.slots
                            .for_date(@selected_date)
                            .available
  end

  def new
    @course = Course.new
  end

  def create
    @course = Course.new(course_params)
    @course.user = current_user
    if @course.save
      redirect_to course_path(@course)
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      redirect_to course_path(@course)
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @course.destroy
    redirect_to courses_path
  end

  private

  def course_params
    params.require(:course).permit(:title, :description, :photo)
  end

  def set_courses
    @course = Course.find(params[:id])
  end
end
