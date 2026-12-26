cask "peekbus" do
  version "0.12.0"
  sha256 "828c9810697cadab4203448cac9bfd0ab59775077faddd867866e7c53c488727"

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
