cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.3"
  sha256 arm:   "39eaa92d3a999b458ba11ef8fc40d039d4bf307595a1b6e4263d57e3c2ed09ab",
         intel: "05d742f69d55ffb27a7cabdc36fea53b2cbfb95587bf3c84f1c578c981d42f7e"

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
