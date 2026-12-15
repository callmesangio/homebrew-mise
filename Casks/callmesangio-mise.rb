cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.9"
  sha256 arm:          "e2c69f380c25d670a379758b90da72b787238611abafecaf43e24fa4adc7e971",
         intel:        "7751dc6e4172582321f9400c30cf8681945280f985a7dee16e7696b0ef36941d",
         arm64_linux:  "ac9260bc843eb9471955c97614f37f7593e7820512e21032e9f1a5315f07326d",
         x86_64_linux: "ddcfe230f56a2b0a6d66c1cc040c8d48d165d70757709c9f73a211e6fdac637c"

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
