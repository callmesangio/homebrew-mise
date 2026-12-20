cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.14"
  sha256 arm:          "43af8ddb4450620876e2965ecb06439cd6a7e57a3a94f3dd364b75f62cd16fc6",
         intel:        "6ba68e9027c821519e5dd8e121fb5d2728e2599468879716dedc412d84b4009c",
         arm64_linux:  "25c5d2907d658e1dc9d31f04a12c96b816f87536796ace07f6192e304e0750ed",
         x86_64_linux: "36c2132109d8edefa142736e6d1cce12b7dcf590c46bbe48c9a8e5da890de598"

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
