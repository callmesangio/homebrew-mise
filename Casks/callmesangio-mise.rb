cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.19"
  sha256 arm:          "76990fe7c91b152b127230de11586220c3eca9b7f3c5fb3e73ac2eb5933dc77c",
         intel:        "2b0ed6caf7b7d368b458654691e9b1c5a7163496bfcfa884af221277c830d125",
         arm64_linux:  "07a75ef3fdcdbe5318afd637f35bd27eede26d68d7bcedeb3626e58bc76a15ef",
         x86_64_linux: "6352bdb43f14ec760e8cf52be2ac4f41c0434d66d0b053db31ed01a036b5e63c"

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
