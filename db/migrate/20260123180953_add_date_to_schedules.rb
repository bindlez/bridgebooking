class AddDateToSchedules < ActiveRecord::Migration[8.1]
  def change
    add_column :schedules, :date, :date
  end
end
