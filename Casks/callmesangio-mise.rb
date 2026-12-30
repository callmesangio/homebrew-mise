cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.22"
  sha256 arm:          "de52490eaee9eb45726559bf0259ac2dc22e906459d468c875cf4ac9e29b8f15",
         intel:        "8e1a752f1e5d07aa8824a76cbf864c62410c1e60ecd6a91b8e5ff34eaa50c758",
         arm64_linux:  "cb4a03e6273bc0663371273863d095e168158a9da3c9e953586cd26cd323d773",
         x86_64_linux: "443448533363a0783760ff5996b0ab4dfc72eab43d7557538340fc25a9baa80c"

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
