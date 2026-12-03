# frozen_string_literal: true

# Staging runs on a copy of the production database, so its users are real
# people. With DISABLE_EMAIL_DELIVERY=true no email leaves the server
# (notifications, digests, newsletters); mails are still built and logged.
# Never set it in production.
if ENV["DISABLE_EMAIL_DELIVERY"] == "true"
  ActiveSupport.on_load(:action_mailer) do
    self.perform_deliveries = false
  end
end
