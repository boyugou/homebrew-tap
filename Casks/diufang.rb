# frozen_string_literal: true

cask "diufang" do
  version "1.4.0"
  sha256 "7445b9a209495d32e9135f9ba8e0195ce2f3003e3bd0a84fed4ce06fcdafacd8"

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
