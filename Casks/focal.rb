cask "focal" do
  version "0.7.0-1"
  sha256 "532052fe3b129b56b16dfe1b1a8377dd17de25b09e891ca2177a53e6bf222f17"

  url "https://github.com/chenzizhao/focal/releases/download/v#{version}/Focal-#{version}.zip"
  name "Focal"
  desc "Focused Markdown editor with live rendering, opened from the terminal"
  homepage "https://github.com/chenzizhao/focal"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Focal.app"
  binary "#{appdir}/Focal.app/Contents/MacOS/focal"

  caveats <<~EOS
    Focal is ad-hoc signed (not notarized by Apple). On first install, run:
      xattr -dr com.apple.quarantine "#{appdir}/Focal.app"
  EOS

  zap trash: [
    "~/Library/Application Support/Focal",
    "~/Library/Caches/com.niklasheer.focal",
    "~/Library/HTTPStorages/com.niklasheer.focal",
    "~/Library/Preferences/com.niklasheer.focal.plist",
    "~/Library/WebKit/com.niklasheer.focal",
  ]
end
