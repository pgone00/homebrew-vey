cask "vey-host" do
  version "1.0.3,236"
  sha256 "47cafcf7da6646f7bdb9e84268f650ffd676dbe351166f14b67c6e3cc338e2b5"

  url "https://github.com/pgone00/vey-releases/releases/download/mac-host-v1.0.3/Vey-Host-#{version.csv.first}-#{version.csv.second}-macOS-arm64.zip",
      verified: "github.com/pgone00/vey-releases/"
  name "Vey Host"
  desc "Free, direct remote desktop host for Apple Silicon Macs (for Vey)"
  homepage "https://withvey.com/"

  livecheck do
    url "https://withvey.com/updates/stable.json"
    strategy :json do |json|
      # The feed is a signed envelope: "payload" holds the Base64 policy JSON.
      payload = json["payload"]
      next if payload.blank?

      host = JSON.parse(payload.unpack1("m")).dig("products", "mac-host")
      next if host.blank?

      "#{host["displayVersion"]},#{host["latestBuild"]}" if host["displayVersion"] && host["latestBuild"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Vey Host.app"

  uninstall quit: "app.vey.independent-host"

  zap trash: [
    "~/Library/Application Support/Vey Host",
    "~/Library/Caches/app.vey.independent-host",
    "~/Library/Preferences/app.vey.independent-host.plist",
  ]
end
