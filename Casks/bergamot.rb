cask "bergamot" do
  version "0.4.0"
  sha256 "45c3ac8adea780e842a0b166fe3881cae1dcbd122a6748d5e9d1ee0c12aa585a"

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
