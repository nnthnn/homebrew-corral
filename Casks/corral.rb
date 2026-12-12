cask "corral" do
  version "0.10.0"
  sha256 "f51823d8c8b25071a3e029657772343e27078066725f31a30141dae260ce6c25"

  url "https://github.com/nnthnn/corral/releases/download/v#{version}/Corral_#{version}_aarch64.dmg",
      verified: "github.com/nnthnn/corral/"
  name "Corral"
  desc "Run parallel coding-agent sessions, each in its own git worktree"
  homepage "https://github.com/nnthnn/corral"

  depends_on arch: :arm64
  depends_on :macos

  app "Corral.app"

  zap trash: [
    "~/.config/corral",
    "~/.local/share/corral",
  ]
end
