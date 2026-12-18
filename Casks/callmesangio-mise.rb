cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.12"
  sha256 arm:          "97480392965b49609b49d20cd25bcfeb4a786f349d0adea854d886a6530cbe64",
         intel:        "931637ad0b05147b6cba00647f8ec39562d7c94b3472ccf4cb3ef086937190d8",
         arm64_linux:  "4adfd7971e5a28eb58174b72847468f538daee182e89458ef0119cc7fbe487ef",
         x86_64_linux: "7b674bd44f4428aab364c6dcdac46373180d0786fdc8e3196e727fc6a570830c"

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
