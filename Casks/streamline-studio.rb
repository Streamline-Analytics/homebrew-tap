cask "streamline-studio" do
  version "0.6.4"
  sha256 "01c9a5e6d33c6b48a832cb5aa4f42277a302ad869596e70cd445d17a9d6676a5"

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
