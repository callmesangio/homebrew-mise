cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.6"
  sha256 arm:          "71bdfa055c88d95dd33bd3879981d165baaec8efce57cb541a4c1d423e5b7b46",
         intel:        "acc9795d505e4514e02a416fa32bb6ac303d878a4854e8825f96839eca9ed2c3",
         arm64_linux:  "abec2c995262ea6f2d59333d9fca67fadc3345c9b723ec47fdf6f2362bcf7685",
         x86_64_linux: "50f9a4f463af1b6782a28aaf84d6c2a627799e21a4fb2d22f5564928056aebf9"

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
