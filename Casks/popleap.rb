cask "popleap" do
  version "1.0.7"
  sha256 "7ccb7c71c0eb375aad83da7501300f73d1094629c4ca39e5695c3974604ba020"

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
