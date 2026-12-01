cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"

  version "2026.11.16"
  sha256 arm:   "cf610b80ea9866c01b4a6aafbba417bc16798fd47761b703189d6a8bcd51794f",
         intel: "e559f5e34fe1e5cb8552833f5e0ac0fe830ec84c12b6c6a3049999590f604f2f"

  url "https://github.com/jdx/mise/releases/download/v#{version}/mise-v#{version}-macos-#{arch}.tar.xz"
  name "mise"
  desc "Dev tools, environment variables, and tasks in one project config"
  homepage "https://mise.jdx.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  binary "mise/bin/mise"
  manpage "mise/man/man1/mise.1"
  generate_completions_from_executable "mise/bin/mise", "completion"
end
