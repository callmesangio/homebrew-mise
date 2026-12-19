cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.13"
  sha256 arm:          "b6fbbf5b6f35fb5be668c590197e5c2874ad96dae60836c507794e8506a6ecfa",
         intel:        "c9b4d92398491e9d0759a3a918d5b69a47773c339f114de5c4a39983bbc1e039",
         arm64_linux:  "01d2957d838ba992349f46e56e48e067be38937094fd93265a0365b374ad42e0",
         x86_64_linux: "225bf31aad27eaba7c04d9b4f70d3226f55ebfcd35f92f23e8ac4601c92e0ab2"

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
