cask "corral" do
  version "0.13.0"
  sha256 "3494b7ee6862ef9cd354c885e6378ff7a518629cef0db5ba2645ef8f2e9305ff"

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
