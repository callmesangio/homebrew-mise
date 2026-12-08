cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.5"
  sha256 arm:          "7490fbb5e7cec08d4ba40b07901d90838da39536e56d922e28f77d446c4bbee5",
         intel:        "04a87dd32130989d9e142390f515a991789635c7b13226ce615898ed5db4ad38",
         arm64_linux:  "bb1375b3af9e4cc0a4d90703263c3be545a3ab9defa26d20248ada82849f6890",
         x86_64_linux: "669b860e1cb6871a1a0ca79884699c5decde592774e040797254f6d099e80355"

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
