uniq add file, days cant be doubles

if @schedule.locked?
  redirect_to schedules_path, alert: "This schedule is locked and can no longer be edited."
end
