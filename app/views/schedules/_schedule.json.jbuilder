json.extract! schedule, :id, :user_id, :day_of_week, :pickup_time, :dropoff_time, :active, :created_at, :updated_at
json.url schedule_url(schedule, format: :json)
