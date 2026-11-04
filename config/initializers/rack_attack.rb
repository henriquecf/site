Rack::Attack.throttle("chat/messages", limit: 20, period: 1.hour) do |req|
  if req.path == "/chat/messages" && req.post?
    req.session[:chat_session_id]
  end
end

# Images only come in through the token-protected /api/v1/uploads. Active
# Storage's own write routes (direct uploads, disk PUTs) need no token, and
# would let anyone store files on the volume that also holds the databases.
Rack::Attack.blocklist("active_storage/writes") do |req|
  req.path.start_with?("/rails/active_storage/") && !(req.get? || req.head?)
end
