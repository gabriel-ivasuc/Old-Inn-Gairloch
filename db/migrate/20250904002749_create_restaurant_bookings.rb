class CreateRestaurantBookings < ActiveRecord::Migration[7.1]
  def change
    create_table :restaurant_bookings do |t|
      t.string :guest_name
      t.string :email
      t.integer :number_of_people
      t.date :date
      t.time :time
      t.text :notes

      t.timestamps
    end
  end
end
