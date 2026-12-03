# frozen_string_literal: true

require "open3"

# A new checkout can have no commits; use the publication date in that case.
Jekyll::Hooks.register :posts, :post_init do |post|
  count, status = Open3.capture2e("git", "rev-list", "--count", "HEAD", "--", post.path)
  next unless status.success? && count.to_i > 1

  modified, status = Open3.capture2e("git", "log", "-1", "--pretty=%ad", "--date=iso", "--", post.path)
  post.data["last_modified_at"] = modified.strip if status.success?
end
