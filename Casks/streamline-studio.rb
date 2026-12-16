cask "streamline-studio" do
  version "0.5.0"
  sha256 "a1a2da106b89c7f84d73d530690edd677a844a63ff6071e848678a7c1dca7653"

  url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/Streamline.Studio_#{version}_universal.dmg",
      verified: "github.com/Streamline-Analytics/streamline-studio/"
  name "Streamline Studio"
  desc "Native 12-engine SQL Management Studio built in pure Rust"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Streamline Studio.app"

  zap trash: [
    "~/Library/Application Support/com.streamline-analytics.studio",
    "~/Library/Caches/com.streamline-analytics.studio",
    "~/Library/Preferences/com.streamline-analytics.studio.plist",
    "~/Library/Saved Application State/com.streamline-analytics.studio.savedState",
  ]
end
