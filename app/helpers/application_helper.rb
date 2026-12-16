require "digest"

module ApplicationHelper
  def gravatar_hash(email)
    Digest::SHA256.hexdigest(email.strip.downcase)
  end

  def avatar_url(email)
    "https://0.gravatar.com/avatar/#{gravatar_hash(email)}"
  end
end
