# frozen_string_literal: true

cask "diufang" do
  version "1.1.0"
  sha256 "0cc621415d0e568fc3a0d6c769d6d1d0df31a48975b1af48329fde7a399d5527"

  url "https://github.com/boyugou/diufang/releases/download/v#{version}/diufang.dmg"
  name "Diufang"
  name "丢方"
  desc "Traditional board game from Guanzhong with eleven regional rule sets"
  homepage "https://boyugou.github.io/diufang/en/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Diufang.app"

  # Keep saved games and player settings on uninstall.
end
