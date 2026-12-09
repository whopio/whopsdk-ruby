# frozen_string_literal: true

module Whop_sdk
  module Internal
    # The generated clients pass `cursor_field: :end_cursor`, which the response models declare on
    # `page_info`, not at the root, so reading it off the page raised NoMethodError on every list's
    # first page. The iterator's line that read the cursor calls this instead (sdks/ruby/patches.ts in
    # whop-monorepo), and `require "whop_sdk"` loads this file after the iterator
    # (requirePaths in sdks/ruby/fern/generators.yml).
    class CursorPageIterator
      private def extract_cursor(page)
        return page.send(@cursor_field) if page.respond_to?(@cursor_field)

        page_info = page.respond_to?(:page_info) ? page.page_info : nil
        return page_info.send(@cursor_field) if page_info.respond_to?(@cursor_field)

        nil
      end
    end
  end
end
