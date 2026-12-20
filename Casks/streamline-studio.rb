cask "streamline-studio" do
  version "0.8.0"
  sha256 "110846c7ec74eab1d857563c686cd2c8e98dff5dccc35b63d4470e23afc5b307"

  url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/Streamline.Studio_#{version}_universal.dmg"
  name "Streamline Studio"
  desc "Native 13-engine SQL & DAX Management Studio (Power BI / DAX Studio, VertiPaq Analyzer, Fabric, SQL Server, Athena, Snowflake, Databricks, Postgres, BigQuery, DuckDB, MySQL, ClickHouse, Trino, SQLite)"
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
