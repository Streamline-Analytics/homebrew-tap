cask "streamline-studio" do
  version "0.6.5"
  sha256 "308cd76cd543b1b5ed122295930d0b3709db582971535abcc6365c48da83181f"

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
