cask "streamline-studio" do
  version "0.6.2"
  sha256 "d1786b76ef82095b28f22964b189d8ccfcfc9b3fa7f881c8a53bfcb986210e91"

  url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/Streamline.Studio_#{version}_universal.dmg"
  name "Streamline Studio"
  desc "Native 12-engine SQL Management Studio (Fabric, SQL Server, Athena, Snowflake, Databricks, Postgres, BigQuery, DuckDB, MySQL, ClickHouse, Trino, SQLite)"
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
