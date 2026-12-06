cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.4"
  sha256 arm:          "e43b5d232e3dd09b78f70562de4a53eb9075665fa3ffd6ad2358631887e2eced",
         intel:        "9c5d24a14c5a8d7e70065f28db6278bebfa283e63ca5bd06e6c1484252a46c48",
         arm64_linux:  "b03423cec98d7d5bce836a85c5facb9c740a8f4e9047f4e546491bd82cdddef1",
         x86_64_linux: "09d6a96f388814f60a814fd14a1458aa7804eabc457ad135e3d4ec7ebb226e8c"

  url "https://github.com/jdx/mise/releases/download/v#{version}/mise-v#{version}-#{os}-#{arch}.tar.xz"
  name "mise"
  desc "Dev tools, environment variables, and tasks in one project config"
  homepage "https://mise.jdx.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "mise/bin/mise"
  manpage "mise/man/man1/mise.1"
  generate_completions_from_executable "mise/bin/mise", "completion"
end
