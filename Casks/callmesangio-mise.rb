cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.8"
  sha256 arm:          "384fc739a312d02f1d9b35a063b3d403eec8833945bd4c88b36578e2377efa03",
         intel:        "c129c101dea0e88ee1d113e9b99a34e5d8d09484abf4c7ee0e2d077eddb04e39",
         arm64_linux:  "9d7cdfe0610b4dddcf098e7f89930a022f7486db8951c61b0832426805a972e7",
         x86_64_linux: "5b63a3533a6ecf6a5d11965d4bd2fea6ff2802b5f286b202dd36d911fc8c984c"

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
