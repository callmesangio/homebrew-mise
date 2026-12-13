cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.7"
  sha256 arm:          "e287fbd227654098569f54f8b321466ec1619f177665cda3f1aef008891481f3",
         intel:        "339dc38fde9625235c07ad6688c0b537343e9e4d3c3aa059f6523ce948341954",
         arm64_linux:  "3086f048884c3666f62436c4c0aa953e27c49a00e07a2f72f331582eb42d62e8",
         x86_64_linux: "397c10417abb1f035e26cb2f9abef1c7450148f84776394cdd95caae8148007f"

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
