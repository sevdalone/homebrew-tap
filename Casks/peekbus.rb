cask "peekbus" do
  version "0.10.1"
  sha256 "392ba499645cea623de045dff06407b9a0b2d27f8f9c05b932724db92a150301"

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
