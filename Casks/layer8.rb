cask "layer8" do
  version "1.3.14"
  sha256 "5ffb1104616698e175735e9ae5a38c1beeb0ed2998ce82a37192be4d4c40a97b"

  url "https://github.com/crashPopeye/layer8/releases/download/v#{version}/layer8_#{version}_universal.dmg"
  name "layer8"
  desc "Desktop app for running coding agents on real work"
  homepage "https://crashpopeye.github.io/layer8/"

  auto_updates true
  depends_on :macos

  app "layer8.app"
  binary "#{appdir}/layer8.app/Contents/MacOS/layer8d", target: "layer8"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/layer8.app"],
        writable_paths: ["{{appdir}}/layer8.app"]
  end

  uninstall launchctl: "dev.layer8.daemon",
            quit:      "dev.layer8.app"

  zap trash: [
    "~/.layer8",
    "~/Library/LaunchAgents/dev.layer8.daemon.plist",
  ]
end
