cask "lucidshot" do
  version "1.3.2"
  sha256 "5c18bb51ba5e9b3a403a2ba11df07fc72444837ba5b66553af2493febbef7702"

  url "https://github.com/congxiao9399/LucidShot/releases/download/v#{version}/LucidShot-#{version}.dmg"
  name "LucidShot"
  desc "Ultra-lightweight native macOS screenshot, Smart PII auto-redact, auto-zoom recording, OCR & AI studio"
  homepage "https://congxiao9399.github.io/LucidShot/"

  depends_on macos: ">= :sonoma"

  app "LucidShot.app"
  binary "#{appdir}/LucidShot.app/Contents/MacOS/LucidShot", target: "lucidshot"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/LucidShot.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/LucidShot",
    "~/Library/Preferences/io.github.congxiao9399.LucidShot.plist",
  ]
end
