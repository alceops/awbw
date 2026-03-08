module EventRegistrationSession
  extend ActiveSupport::Concern

  private

  def store_event_reg_slug(event_id, slug)
    session[:event_reg_slugs] ||= {}
    session[:event_reg_slugs][event_id.to_s] = slug
  end

  def clear_event_reg_slug(event_id)
    return unless session[:event_reg_slugs]
    session[:event_reg_slugs].delete(event_id.to_s)
  end

  def event_reg_slug_for(event_id)
    session.dig(:event_reg_slugs, event_id.to_s)
  end
end
