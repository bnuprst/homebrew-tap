cask "bergamot" do
  version "0.2.0"
  sha256 "1505f3f29f9cae994f4366db3114994d1cc71bb495500f7496a86f0adf131985"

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
