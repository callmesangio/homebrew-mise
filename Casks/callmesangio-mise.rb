cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.17"
  sha256 arm:          "0dde6071decf21ce9e4d02d25fb33c8213ea5cfa5d3e8ad1087d1128a1f8b5ab",
         intel:        "2cf01e2c80c799630392a261771c7a1f49f16d028cda41db84f33450cbbd2c0e",
         arm64_linux:  "2608ffa4b70cec1e81b10590447f913a09c7a0c860e2ac55b8cd31eb22daf259",
         x86_64_linux: "0457af21d7007896544bdeab37fba8edd605e55a5937a50a8ddcb9dabc56f779"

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
