cask "popleap" do
  version "1.1.0"
  sha256 "75c1beff1b48167eaffeece357d7f00640984e09b7c81e44c01981bff66279da"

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

  depends_on macos: :sequoia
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
