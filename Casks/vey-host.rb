cask "vey-host" do
  version "1.0.1,229"
  sha256 "882d82d419276f417b8f6a64e144b98b8c4d18037d3d3d8e8b4ed4a6e03dd520"

  url "https://github.com/pgone00/vey-releases/releases/download/mac-host-v1.0.1/Vey-Host-#{version.csv.first}-#{version.csv.second}-macOS-arm64.zip",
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
