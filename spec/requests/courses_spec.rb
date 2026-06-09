# require 'rails_helper'

# RSpec.describe "Courses", type: :request do
#   let(:user) { create(:user) }
#   let(:course) { create(:course, owner: owner) }

#   describe "GET /courses" do
#     context "without authentication" do
#       it "redirects to login" do
#         get courses_path
#         expect(response).to redirect_to(new_user_session_path)
#       end

#       it "returns 302" do
#         get courses_path
#         expect(response).to have_http_status(:found)
#       end
#     end

#     context "with authentication" do
#       before do
#         sign_in owner
#         create_list(:course, 3, :with_photo, user: owner)
#       end


#       it "returns 200 with the owner courses" do
#         get courses_path

#         expect(response).to have_http_status(:ok)
#       end
#     end
#   end
#   describe "GET/courses/:id" do
#     let(:course) { create(:course, :with_photo, user: owner) }

#     context "when not authenticated" do
#       before do
#         get course_path(course)
#       end

#       it "redirects to sign in" do
#         expect(response).to redirect_to(new_user_session_path)
#       end

#       it "returns 302" do
#         expect(response).to have_http_status(:found)
#       end
#     end

#     context "when authenticated as the owner" do

#       before do
#         sign_in owner
#         get course_path(course)
#       end

#       it "returns success" do
#         expect(response).to have_http_status(:ok)
#       end

#       it "renders the course" do
#         expect(response.body).to include(course.title)
#       end
#     end
#   end

#   describe "GET/courses/new" do
#     context "When not authenticated" do
#       it "redirect to sign_in" do
#         get new_course_path

#         expect(response).to redirect_to(new_user_session_path)
#       end
#       it "returns 302" do
#         get new_course_path
#         expect(response).to have_http_status(:found)
#       end
#     end

#     context "when signed in" do
#       before do
#         sign_in owner
#       end
#       it "return succes" do
#         get new_course_path
#         expect(response).to have_http_status(:ok)
#         expect(response.body).to include('Create new course')
#       end

#     end
#   end

#   describe "POST/courses" do
#     context "when not authenticated" do
#       it "redirects to sign in" do
#         post courses_path, params: {
#           course: {
#             title: "Golf",
#             description: "New field"
#           }
#         }
#         expect(response).to redirect_to(new_user_session_path)
#       end
#     end

#     let(:photo) do
#       fixture_file_upload(
#         Rails.root.join("spec/fixtures/files/photo.jpg"),
#         "image/jpeg"
#       )
#     end

#     context "when user signed_in with valid attributes" do
#       before do
#         sign_in owner
#       end
#       it "create a course and redirect to showpage" do
#         expect do
#           post courses_path, params: {
#             course: {
#               title: "Ruby on Rails",
#               description: "Learn Rails from scratch",
#               photo: photo
#             }
#           }
#         end.to change(Course, :count).by(1)
#         expect(response).to redirect_to(course_path(Course.last))
#       end
#     end

#     context "when user signed_in with invalid attributes" do
#       before do
#         sign_in owner
#       end
#       it "does not create a course" do
#        expect do
#           post courses_path, params: {
#             course: {
#               title: "Ruby on Rails",
#               photo: photo
#             }
#           }
#         end.not_to change(Course, :count)
#         expect(response).to have_http_status(:unprocessable_content)
#       end
#     end
#   end

#   describe "GET/courses/:id/edit" do
#     let(:course) { create(:course, :with_photo, user: owner) }

#     context "When not signed in" do
#       it "redirect to signin" do
#         get edit_course_path(course)
#         expect(response).to redirect_to(new_user_session_path)
#         expect(response).to have_http_status(:found)
#       end
#     end

#     context "When user is signed in" do
#       before do
#         sign_in owner
#       end
#       it "show the edit page" do
#         get edit_course_path(course)
#         expect(response).to have_http_status(:ok)
#         expect(response.body).to include('Edit')
#       end
#     end
#   end

#   describe "PATCH/courses/:id" do
#     let(:course) do
#       create(
#         :course,
#         :with_photo,
#         user: owner,
#         title: "Old Title",
#         description: "Old Description"
#       )
#     end
#     context "when not authenticated" do
#       it "redirects to sign in" do
#         patch course_path(course), params: {
#           course: {
#             title: "New Title"
#           }
#         }
#         expect(response).to redirect_to(new_user_session_path)
#       end
#     end

#     context "when user signed in" do
#       before do
#         sign_in owner
#       end

#       it "updates the course" do
#         patch course_path(course), params: {
#           course: {
#             title: "New Title",
#             description: "New Description"
#           }
#         }

#         course.reload

#         expect(course.title).to eq("New Title")
#         expect(course.description).to eq("New Description")
#         expect(response).to redirect_to(course_path(course))
#       end
#     end
#     context "when authenticated with invalid attributes" do
#       before do
#         sign_in owner
#       end

#       it "does not update the course" do
#         patch course_path(course), params: {
#           course: {
#             title: ""
#           }
#         }

#         expect(course.reload.title).to eq("Old Title")
#         expect(response).to have_http_status(:unprocessable_content)
#       end
#     end
#   end

#   describe "DELETE/courses/:id" do
#     let(:course) { create(:course, :with_photo, user: owner) }
#     context "when user not authenticated" do
#       it "redirects to sign in" do
#         delete course_path(course), params: {
#           course: {
#             title: "New Title"
#           }
#         }
#         expect(response).to redirect_to(new_user_session_path)
#       end
#     end
#     context "when user is authenticated " do
#       before do
#         sign_in owner
#       end
#       it "destroys the course" do
#         expect(Course.exists?(course.id)).to be true

#         expect {
#           delete course_path(course)
#         }.to change(Course, :count).by(-1)
#         expect(response).to redirect_to(courses_path)
#       end
#     end
#   end
# end

require "rails_helper"

RSpec.describe "Courses", type: :request do
  let(:user)  { create(:user) }
  let(:course) { create(:course, :with_photo, user: user) }

  describe "GET /courses" do
    context "without authentication" do
      it " not redirects to login" do
        get courses_path
        expect(response).to have_http_status(:ok)
      end
    end

    context "with authentication" do
      before do
        sign_in user
        create_list(:course, 3, :with_photo, user: user)
      end

      it "returns 200" do
        get courses_path
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe "GET /courses/:id" do
    context "without authentication" do
      it "redirects to login" do
        get course_path(course)
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    context "when authenticated as the user" do
      before { sign_in user }

      it "returns 200" do
        get course_path(course)
        expect(response).to have_http_status(:ok)
      end

      it "renders the course title" do
        get course_path(course)
        expect(response.body).to include(course.title)
      end
    end
  end

  describe "GET /courses/new" do
    context "without authentication" do
      it "redirects to login" do
        get new_course_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    context "with authentication" do
      before { sign_in user }

      it "returns 200" do
        get new_course_path
        expect(response).to have_http_status(:ok)
      end

      it "renders the new course form" do
        get new_course_path
        expect(response.body).to include("Create new course")
      end
    end
  end

  describe "POST /courses" do
    let(:photo) do
      fixture_file_upload(
        Rails.root.join("spec/fixtures/files/photo.jpg"),
        "image/jpeg"
      )
    end

    context "without authentication" do
      it "redirects to login" do
        post courses_path, params: { course: { title: "Golf", description: "New field" } }
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    context "with valid attributes" do
      before { sign_in user }

      it "creates the course" do
        expect {
          post courses_path, params: {
            course: { title: "Ruby on Rails", description: "Learn Rails", photo: photo }
          }
        }.to change(Course, :count).by(1)
      end

      it "redirects to the new course" do
        post courses_path, params: {
          course: { title: "Ruby on Rails", description: "Learn Rails", photo: photo }
        }
        expect(response).to redirect_to(course_path(Course.last))
      end
    end

    context "with invalid attributes" do
      before { sign_in user }

      it "does not create a course" do
        expect {
          post courses_path, params: { course: { title: "Ruby on Rails" } }
        }.not_to change(Course, :count)
      end

      it "returns unprocessable entity" do
        post courses_path, params: { course: { title: "Ruby on Rails" } }
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "PATCH/courses/:id" do
    let(:course) do
      create(
        :course,
        :with_photo,
        user: user,
        title: "Old Title",
        description: "Old Description"
      )
    end
    context "when not authenticated" do
      it "redirects to sign in" do
        patch course_path(course), params: {
          course: {
            title: "New Title"
          }
        }
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    context "when user signed in" do
      before do
        sign_in user
      end

      it "updates the course" do
        patch course_path(course), params: {
          course: {
            title: "New Title",
            description: "New Description"
          }
        }

        course.reload

        expect(course.title).to eq("New Title")
        expect(course.description).to eq("New Description")

      end

      it "redirect to course show" do
        patch course_path(course), params: {
          course: {
            title: "New Title",
            description: "New Description"
          }
        }

        course.reload
        expect(response).to redirect_to(course_path(course))
      end
    end

    context "when authenticated with invalid attributes" do
      before do
        sign_in user
      end

      it "does not update the course" do
        patch course_path(course), params: {
          course: {
            title: ""
          }
        }
        expect(course.reload.title).to eq("Old Title")
        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end
  describe "DELETE /courses/:id" do
    context "when user not authenticated" do
      it "redirects to sign in" do
        delete course_path(course), params: {
          course: {
            title: "New Title"
          }
        }
        expect(response).to redirect_to(new_user_session_path)
      end
    end
    context "when user is authenticated " do
      before do
        sign_in user
      end
      it "destroys the course" do
        expect(Course.exists?(course.id)).to be true

        expect {
          delete course_path(course)
        }.to change(Course, :count).by(-1)

      end

      it "redirect to courses index" do
        expect(Course.exists?(course.id)).to be true
        delete course_path(course)

        expect(response).to redirect_to(courses_path)
      end
    end
  end
end
