cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.16"
  sha256 arm:          "0c1d488f8868b22feb41f5e246402d6c6286ed660af0eb9b3d09903016027980",
         intel:        "0a8f74bf52edaf965f417638745ca232fc14485a468c7188810f0f0f3d7daed2",
         arm64_linux:  "d0a22afb7d2be72cbdeb796dfe5de92c41a8d2515d37fcfeea45e7a85c6ed29a",
         x86_64_linux: "f3830b2dfbab0b7cf2c8272c7c3ab1ba0978e6fee0e23d34f674dd903b7fd4bf"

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
