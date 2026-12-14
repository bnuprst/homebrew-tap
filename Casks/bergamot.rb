cask "bergamot" do
  version "0.4.1"
  sha256 "90666865eaf09844563c3a06e5cca01d7f9fa37ad26a597e782e82fb554ddc31"

  url "https://github.com/bnuprst/Bergamot/releases/download/v#{version}/bergamot-macos-universal.dmg"
  name "Bergamot"
  desc "Lightweight WYSIWYG Markdown and Zettelkasten editor"
  homepage "https://github.com/bnuprst/Bergamot"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "bergamot.app", target: "Bergamot.app"
  binary "#{appdir}/Bergamot.app/Contents/MacOS/bergamot"

  zap trash: [
    "~/Library/Application Support/bergamot",
    "~/Library/Preferences/app.bergamot.editor.plist",
    "~/Library/Saved Application State/app.bergamot.editor.savedState",
  ]
end
