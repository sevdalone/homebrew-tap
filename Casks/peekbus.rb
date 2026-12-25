cask "peekbus" do
  version "0.10.0"
  sha256 "eaaff68ff0787370225e4d11ac96064811117dfc811329ae4508f9fd7f078414"

  url "https://github.com/sevdalone/peekbus/releases/download/v#{version}/Peekbus-osx-arm64.zip"
  name "Peekbus"
  desc "Browse, fix and send Azure Service Bus and RabbitMQ messages"
  homepage "https://sevdalone.github.io/peekbus/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Peekbus.app"
  binary "#{appdir}/Peekbus.app/Contents/MacOS/Peekbus", target: "peekbus"

  zap trash: "~/Library/Application Support/Peekbus"

  caveats <<~EOS
    Peekbus isn't signed by Apple yet. Open it once, then choose Open Anyway
    in System Settings, Privacy & Security.
  EOS
end
