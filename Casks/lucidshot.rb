cask "lucidshot" do
  version "1.2.0"
  sha256 "62db498845eb61a836c5a519b77a682845f32dfa6ef3abe4b1ca6b190e7f94d1"

  url "https://github.com/congxiao9399/LucidShot/releases/download/v#{version}/LucidShot-#{version}.dmg"
  name "LucidShot"
  desc "Ultra-lightweight native macOS screenshot, Smart PII auto-redact, auto-zoom recording, OCR & AI studio"
  homepage "https://congxiao9399.github.io/LucidShot/"

  depends_on macos: ">= :sonoma"

  app "LucidShot.app"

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
