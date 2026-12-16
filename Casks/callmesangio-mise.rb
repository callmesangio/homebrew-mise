cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.10"
  sha256 arm:          "e26801680e8d523697966e9b0ad5fe34ac02975943d2dca492eb2a71b34fdb45",
         intel:        "f9dbdcd492232293f3487be492eac6ba6c364c9163e1469d26ee3acbe1f4a711",
         arm64_linux:  "6935b9c4770ae16931b888c4b3cf94b17b28ccc64d619712d829dd1749c24537",
         x86_64_linux: "94728d42b194c504cb8e2fe613ad352bc8478404a67ea4bd1a2eefc734153402"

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
