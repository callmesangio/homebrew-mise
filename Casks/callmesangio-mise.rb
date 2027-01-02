cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2027.1.0"
  sha256 arm:          "0bdcfbf5dad297d3cdca65b699d5c5253892e5936a3b0fe6fe08e531475b1f58",
         intel:        "afe9ffe42bc7a257f6d2f0840dc21d47e15bd10611162e5eb47a7dd683f1bd11",
         arm64_linux:  "81f94023cb200aee16bafe92a31253bb8ac5f649e0ade7130ed63ed76fd33d94",
         x86_64_linux: "51c989f20c48c8bdc70dbbcd172439cdf1a2288193873f3defe8bb729d1ff0be"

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
