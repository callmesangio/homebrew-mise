cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"

  version "2026.11.15"
  sha256 arm:   "97add15f8e58e073b172a81909a104c46411c8febe8e8f95d1dcae988a41a687",
         intel: "e03293df29229fbf3599405866abe973c588e73dd1236de5a4bd5b41e0c004dd"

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
