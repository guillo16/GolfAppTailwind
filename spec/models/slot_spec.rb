require 'rails_helper'
# spec/models/slot_spec.rb
RSpec.describe Slot, type: :model do
  let(:slot) { build(:slot) }
  it 'is valid with valid attributes' do
    expect(slot).to be_valid
  end

  it 'invalid without a date' do
    slot.date = nil

    expect(slot).not_to be_valid
    expect(slot.errors[:date]).to include("can't be blank")
  end

  it 'invalid withour a start_time' do
    slot.start_time = nil

    expect(slot).not_to be_valid
    expect(slot.errors[:start_time]).to include("can't be blank")
  end

  it 'invalid without a price' do
    slot.price = nil

    expect(slot).not_to be_valid
    expect(slot.errors[:price]).to include("can't be blank")
  end

  it 'invalid withour a capacity' do
    slot.capacity = nil

    expect(slot).not_to be_valid
    expect(slot.errors[:capacity]).to include("can't be blank")
  end

  it 'invalid without a course' do
    slot.course = nil

    expect(slot).not_to be_valid
    expect(slot.errors[:course]).to include("must exist")
  end

  it "expect price to be a number greater or equal than 0" do
    slot.price = -1

    expect(slot).not_to be_valid
    expect(slot.errors[:price]).to include("must be greater than or equal to 0")
  end

  it "expect capacity to be a number greater or equal than 0" do
    slot.capacity = -1

    expect(slot).not_to be_valid
    expect(slot.errors[:capacity]).to include("must be greater than 0")
  end

  context "custom validation" do
    subject(:slot) { build(:slot, date: Date.yesterday) }
    it "is invalid when date is in the past" do
      expect(slot).not_to be_valid
      expect(slot.errors[:date]).to include("cannot be in the past")
    end
  end

  context "when a slot already exists for the same course, date and start_time" do
      let(:course) { create(:course, :with_photo) }

      before do
        create(:slot, course: course, date: Date.tomorrow, start_time: "09:00")
      end

      it "is invalid" do
        duplicate = build(:slot, course: course, date: Date.tomorrow, start_time: "09:00")
        expect(duplicate).not_to be_valid
      end
    end

    context "when same time on a different date" do
      let(:course) { create(:course, :with_photo) }

      before do
        create(:slot, course: course, date: Date.tomorrow + 1, start_time: "09:00")
      end

      it "is valid" do
        different_date = build(:slot, course: course, date: Date.tomorrow + 2, start_time: "09:00")
        expect(different_date).to be_valid
      end
    end

end


# describe "validations" do
#     subject(:slot) { build(:slot) }

#     it { is_expected.to be_valid }
#     it { is_expected.to validate_presence_of(:date) }
#     it { is_expected.to validate_presence_of(:start_time) }
#     it { is_expected.to validate_presence_of(:price) }
#     it { is_expected.to validate_presence_of(:capacity) }

#     it { is_expected.to validate_numericality_of(:price)
#                           .is_greater_than_or_equal_to(0) }
#     it { is_expected.to validate_numericality_of(:capacity)
#                           .is_greater_than(0)
#                           .only_integer }
#   end

#   describe "custom validations" do
#     describe "#date_cannot_be_in_the_past" do
#       context "when date is in the past" do
#         subject(:slot) { build(:slot, date: Date.yesterday) }

#         it "is invalid" do
#           expect(slot).not_to be_valid
#           expect(slot.errors[:date]).to include("cannot be in the past")
#         end
#       end

#       context "when date is today" do
#         subject(:slot) { build(:slot, date: Date.today) }

#         it "is valid" do
#           expect(slot).to be_valid
#         end
#       end

#       context "when date is in the future" do
#         subject(:slot) { build(:slot, date: Date.tomorrow) }

#         it "is valid" do
#           expect(slot).to be_valid
#         end
#       end
#     end
#   end

#   describe "uniqueness" do
#     context "when a slot already exists for the same course, date and start_time" do
#       let(:course) { create(:course) }

#       before do
#         create(:slot, course: course, date: Date.tomorrow, start_time: "09:00")
#       end

#       it "is invalid" do
#         duplicate = build(:slot, course: course, date: Date.tomorrow, start_time: "09:00")
#         expect(duplicate).not_to be_valid
#       end
#     end

#     context "when same time on a different date" do
#       let(:course) { create(:course) }

#       before do
#         create(:slot, course: course, date: Date.tomorrow, start_time: "09:00")
#       end

#       it "is valid" do
#         different_date = build(:slot, course: course, date: Date.tomorrow + 1, start_time: "09:00")
#         expect(different_date).to be_valid
#       end
#     end
#   end

#   describe "scopes" do
#     describe ".upcoming" do
#       it "returns only slots from today onwards ordered by date and time" do
#         past_slot   = create(:slot, date: Date.yesterday)
#         today_slot  = create(:slot, date: Date.today)
#         future_slot = create(:slot, date: Date.tomorrow)

#         expect(Slot.upcoming).to eq([today_slot, future_slot])
#         expect(Slot.upcoming).not_to include(past_slot)
#       end
#     end

#     describe ".for_date" do
#       it "returns only slots for that date ordered by start_time" do
#         target  = create(:slot, date: Date.tomorrow, start_time: "09:00")
#         other   = create(:slot, date: Date.tomorrow + 1, start_time: "09:00")

#         expect(Slot.for_date(Date.tomorrow)).to include(target)
#         expect(Slot.for_date(Date.tomorrow)).not_to include(other)
#       end
#     end

#     describe ".available" do
#       let(:slot) { create(:slot, capacity: 2) }

#       it "includes slots with open spots" do
#         create(:booking, slot: slot)

#         expect(Slot.available).to include(slot)
#       end

#       it "excludes fully booked slots" do
#         create_list(:booking, 2, slot: slot)

#         expect(Slot.available).not_to include(slot)
#       end

#       it "includes slots with no bookings at all" do
#         expect(Slot.available).to include(slot)
#       end
#     end
#   end

#   describe "instance methods" do
#     describe "#available?" do
#       let(:slot) { create(:slot, capacity: 2) }

#       context "when under capacity" do
#         before { create(:booking, slot: slot) }

#         it "returns true" do
#           expect(slot.available?).to be true
#         end
#       end

#       context "when at full capacity" do
#         before { create_list(:booking, 2, slot: slot) }

#         it "returns false" do
#           expect(slot.available?).to be false
#         end
#       end
#     end

#     describe "#full?" do
#       let(:slot) { create(:slot, capacity: 1) }

#       it "returns true when no spots remaining" do
#         create(:booking, slot: slot)
#         expect(slot.full?).to be true
#       end

#       it "returns false when spots remain" do
#         expect(slot.full?).to be false
#       end
#     end

#     describe "#spots_remaining" do
#       let(:slot) { create(:slot, capacity: 4) }

#       it "returns the correct number of open spots" do
#         create_list(:booking, 3, slot: slot)
#         expect(slot.spots_remaining).to eq(1)
#       end

#       it "returns full capacity when no bookings exist" do
#         expect(slot.spots_remaining).to eq(4)
#       end
#     end

#     describe "#formatted_time" do
#       it "returns the time as HH:MM string" do
#         slot = build(:slot, start_time: "09:15")
#         expect(slot.formatted_time).to eq("09:15")
#       end
#     end
#   end
