cask "corral" do
  version "0.12.0"
  sha256 "b7810260c2526040bab04bd2475ae56bcd1662c7d6341075d0b1ce1c4d605585"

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
