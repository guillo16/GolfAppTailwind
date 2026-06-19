class AddPaymentFieldsToBookings < ActiveRecord::Migration[7.1]
  def change
    add_column :bookings, :stripe_payment_intent_id, :string
    add_column :bookings, :deposit_amount, :decimal, precision: 8, scale: 2
    add_column :bookings, :total_amount, :decimal, precision: 8, scale: 2

    add_index :bookings, :stripe_payment_intent_id, unique: true
  end
end
