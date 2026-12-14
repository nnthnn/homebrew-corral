cask "corral" do
  version "0.11.0"
  sha256 "d1d43f40104e87d6d1adcb5d92e8e754ac6228961020f3d30a11556df0786e3f"

  url "https://github.com/nnthnn/corral/releases/download/v#{version}/Corral_#{version}_aarch64.dmg"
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
