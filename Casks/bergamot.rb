cask "bergamot" do
  version "0.1.1"
  sha256 "c725461010bec440af403654d0ac01c53ac3a419fda7cc213165a2b891819dcc"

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
