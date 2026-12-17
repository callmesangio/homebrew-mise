cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.11"
  sha256 arm:          "552f040596c76c638db60e7a16070152ce58512eb2fa9b249ba4d1c632d77e8f",
         intel:        "f0ca3f6b7777995b93e2df54f860ab499a935f0a093c7a8c6c6d0be0e0792c0d",
         arm64_linux:  "f8a90c49268878ad43daf65a25c2f46d9eac07ed0e734a4efafa3693bc539c71",
         x86_64_linux: "6c1e98f33f4cdbdc9c6cb07e0b70b1dd46ccf7a7ecec4d04238465a7bdf80550"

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
