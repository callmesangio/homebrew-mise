cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.21"
  sha256 arm:          "cf6b0cb93bf6f909da32982da14389324fbec7d05184c9e4385be2bdbf137aca",
         intel:        "23e443981a6c941cb702ac2c0e7c53388f44a17c6c208cc55d13e4a75676b4e8",
         arm64_linux:  "b235f46599d79305e058d844a2fc4e5c08a4c2123521c88f3b81f015fad3e343",
         x86_64_linux: "e8c01e000951df171ffa0b5fcdcaf730ac2975d72d1340931b9dddbf2c44319e"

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
