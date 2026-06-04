require 'rails_helper'

RSpec.describe Course, type: :model do
  subject(:course) { build(:course) }

  it 'is valid with valid attributes' do
    expect(course).to be_valid
  end

  it 'requires a title' do
    course.title = nil

    expect(course).not_to be_valid
    expect(course.errors[:title]).to include("can't be blank")
  end

  it 'requires a description' do
    course.description = nil

    expect(course).not_to be_valid
    expect(course.errors[:description]).to include("can't be blank")
  end

  it "requires a User" do
    course.user = nil

    expect(course).not_to be_valid
    expect(course.errors[:user]).to include("must exist")
  end
end
