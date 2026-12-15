# frozen_string_literal: true

cask "lorvex" do
  version "1.0.7,233"
  sha256 "4cd723211bdef5f971c4e8ae5ea3344055b62ee4fb4b10beea08dd719a610f85"

  url "https://github.com/boyugou/lorvex/releases/download/v#{version.csv.first}%2B#{version.csv.second}/Lorvex-macOS-arm64.dmg"
  name "Lorvex"
  desc "Plan tasks and calendar events, track habits and review your day"
  homepage "https://lorvex.app/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)\+(\d+)$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Lorvex.app"
end
