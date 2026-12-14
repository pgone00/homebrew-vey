cask "vey-host" do
  version "1.0,215"
  sha256 "8fcfb5c9628f22235e468537a1a5d91cb630aa2e6d216cccc29ee35b85f59341"

  url "https://github.com/pgone00/vey-releases/releases/download/mac-host-v1.0.0/Vey-Host-#{version.csv.first}-#{version.csv.second}-macOS-arm64.zip",
      verified: "github.com/pgone00/vey-releases/"
  name "Vey Host"
  desc "Free, direct remote desktop host for Apple Silicon Macs (for Vey)"
  homepage "https://withvey.com/"

  livecheck do
    url "https://withvey.com/updates/stable.json"
    strategy :json do |json|
      host = json.dig("products", "mac-host") || json["mac-host"]
      next if host.blank?

      "#{host["version"]},#{host["build"]}" if host["version"] && host["build"]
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
