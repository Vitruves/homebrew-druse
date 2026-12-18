cask "druse" do
      version "1.0.0"
      sha256 "cb1057b5976cd5abfd852230e6e5620f85b64c1862a4671ff1de3fb63654f12e"

      url "https://github.com/Vitruves/Druse/releases/download/#{version}/Druse-#{version}.dmg"
      name "Druse"
      desc "GPU-accelerated structure-based drug design for Apple Silicon"
      homepage "https://vitruves.github.io/Druse/"

      depends_on arch: :arm64
      depends_on macos: ">= :tahoe"

      app "Druse.app"
      binary "#{appdir}/Druse.app/Contents/MacOS/Druse", target: "druse"

      zap trash: [
        "~/Library/Containers/com.druse.app",
        "~/Library/Preferences/com.druse.app.plist",
      ]
    end
