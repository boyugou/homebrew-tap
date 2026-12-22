# frozen_string_literal: true

# script/publish_release.sh in boyugou/HiMarkdown writes the version and the checksum.
cask "hi-markdown" do
  version "0.1.48"
  sha256 "c34dcb9d418a99688c4c6b5b7ba4f81207df14793b128e20c481726d5b2d227e"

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
