cask "bergamot" do
  version "0.3.0"
  sha256 "2e021cd05e3d86da4de33dba563087d8b44337557fe28ec1b2c9fa883630e81b"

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
