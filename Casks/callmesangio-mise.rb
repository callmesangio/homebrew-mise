cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.3"
  sha256 arm:          "39eaa92d3a999b458ba11ef8fc40d039d4bf307595a1b6e4263d57e3c2ed09ab",
         intel:        "05d742f69d55ffb27a7cabdc36fea53b2cbfb95587bf3c84f1c578c981d42f7e",
         arm64_linux:  "4f8ae2e922630a8d265a2c010382093558a7978c2fa1cd854187c2cc14fc85ce",
         x86_64_linux: "f6efaa3345cd9ea3d757e0e9571139967cd321034fe898307e498ecd2a169e9e"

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
