# frozen_string_literal: true

# script/publish_release.sh in boyugou/HiMarkdown writes the version and the checksum.
cask "hi-markdown" do
  version "0.1.51"
  sha256 "7dd82d9941b8bbd3f9c5af880f587d14973b9de6c502fc58c10e9fe792338b83"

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
