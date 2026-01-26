class CreateSchedules < ActiveRecord::Migration[8.1]
  def change
    create_table :schedules do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :day_of_week
      t.time :pickup_time
      t.time :dropoff_time
      t.boolean :active

      t.timestamps
    end
  end
end
