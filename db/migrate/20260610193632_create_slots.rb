class CreateSlots < ActiveRecord::Migration[7.1]
  def change
    create_table :slots do |t|
      t.references :course, null: false, foreign_key: true
      t.date :date
      t.time :start_time
      t.decimal :price, precision: 8, scale: 2
      t.integer :capacity, default: 1

      t.timestamps
    end

    add_index :slots, [:course_id, :date, :start_time], unique: true
  end
end
