cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.15"
  sha256 arm:          "5c8c0e6b89531d9fb071856aedc34980832691f290ca200fd3414e7d6a45f45f",
         intel:        "3a98d53601dab9159bf239267ee3d1272b93c33d3df3a093cb06d28a08b48e9c",
         arm64_linux:  "68f90063da148510d6c396ad01b20686d7b5794cb88e117185684760be54a530",
         x86_64_linux: "96391ec0da41ec9409ca52f0c17bd795e4264f2af30dc344b6f8e42a73ce2aaf"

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
