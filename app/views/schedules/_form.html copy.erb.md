<%= form_with(model: schedule) do |form| %>
  <% if schedule.errors.any? %>
    <div style="color: red">
      <h2><%= pluralize(schedule.errors.count, "error") %> prohibited this schedule from being saved:</h2>

      <ul>
        <% schedule.errors.each do |error| %>
          <li><%= error.full_message %></li>
        <% end %>
      </ul>
    </div>
  <% end %>

  <div>
    <%= form.label :user_id, style: "display: block" %>
    <%= form.text_field :user_id %>
  </div>

  <div>
    <%= form.label :day_of_week, style: "display: block" %>
    <%= form.number_field :day_of_week %>
  </div>

  <div>
    <%= form.label :pickup_time, style: "display: block" %>
    <%= form.time_field :pickup_time %>
  </div>

  <div>
    <%= form.label :dropoff_time, style: "display: block" %>
    <%= form.time_field :dropoff_time %>
  </div>

  <div>
    <%= form.label :active, style: "display: block" %>
    <%= form.checkbox :active %>
  </div>

  <div>
    <%= form.submit %>
  </div>
<% end %>
