cask "lucidshot" do
  version "1.3.0"
  sha256 "944ea6f943595a9e69b1118eca88b7a19fcb9792870c9dc140b66478c216bffd"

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
