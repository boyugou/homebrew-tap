# frozen_string_literal: true

# script/publish_release.sh in boyugou/HiMarkdown writes the version and the checksum.
cask "hi-markdown" do
  version "0.1.44"
  sha256 "7ee346fe3673f1a729e12aebb27430499f869e913ebfddf3e3629d12ef3f2ecc"

  url "https://github.com/boyugou/HiMarkdown/releases/download/v#{version}/Hi-Markdown-#{version}.dmg"
  name "Hi Markdown"
  desc "Edit Markdown files directly on the formatted page"
  homepage "https://boyugou.github.io/HiMarkdown/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hi Markdown.app"

  # No `zap`: the app's container also holds untitled documents and recovery drafts.
end
