cask "popleap" do
  version "1.0.6"
  sha256 "ebfc5e2e6b2ff3a6c07d18c201e5c66c16dc4ecb3a31965c6a6552e851f03763"

  url "https://popleap.app/releases/PopLeap-v#{version}-macos.zip"
  name "PopLeap"
  desc "Lightweight native macOS menu bar organizer and workspace utility"
  homepage "https://popleap.app"

  livecheck do
    url "https://popleap.app/api/update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "PopLeap.app"
  binary "#{appdir}/PopLeap.app/Contents/MacOS/PopLeap", target: "popleap"
  binary "#{appdir}/PopLeap.app/Contents/MacOS/PopLeap", target: "litebar"

  zap trash: [
    "~/Library/Application Support/PopLeap",
    "~/Library/Preferences/app.popleap.PopLeap.plist",
    "~/Library/Caches/app.popleap.PopLeap",
    "~/Library/Caches/popleap",
    "~/Library/HTTPStorages/app.popleap.PopLeap",
  ]
end
