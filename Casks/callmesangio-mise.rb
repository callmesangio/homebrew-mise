cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.2"
  sha256 arm:   "e6a84780248d609efa2a8e0a6c62b83c60236b53c44394c8c488199fbade3d47",
         intel: "968293f479b57e1d663c69c08599fee709ac14ad97ec5d00d5800e5ab7b929f1"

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
