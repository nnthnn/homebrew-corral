cask "corral" do
  version "0.11.0"
  sha256 "c47dd64015336d40d564ed4e473cb026bf2e1f2a9c005e6f5b5669b04c27d02e"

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
