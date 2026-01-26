class AddDriverToSchedules < ActiveRecord::Migration[8.1]
  def change
    add_reference :schedules, :driver, foreign_key: true
  end
end
