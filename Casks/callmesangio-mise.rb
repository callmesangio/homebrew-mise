cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.18"
  sha256 arm:          "a357e26c082d036172926ce153f8dcaf238eced9f2bfb81aa199eba156b0913f",
         intel:        "cfd68dbc3c7f1cbb9fd1f039a17900e91c67660b5688b1c8d003d70a1ae80325",
         arm64_linux:  "316fae51803a47fe9a34288e8b33105e6b666e342945631fce05f1c1e7cf75ad",
         x86_64_linux: "b0b559cf0ec80c693c1d6b40475e0f21c5fdf48cca40c92fc2a47a90870cff38"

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
