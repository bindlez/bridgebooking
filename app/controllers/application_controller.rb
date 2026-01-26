class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  def require_admin!
    redirect_to root_path, alert: "Not authorized" unless current_user&.admin?
  end  

  def redirect_to_index_for_role
    if current_user.admin?
      redirect_to admin_schedules_path
    else
      redirect_to schedules_path
    end
  end  
end
