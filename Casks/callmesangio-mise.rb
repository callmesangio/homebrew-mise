cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.23"
  sha256 arm:          "8b188e1f8c48bf59666aa749aa8bca095a5c7fa012eb5948a03c23df55b6a21a",
         intel:        "2382447bd2528c27a9d2956147e8419f921a3ac8839fa40e43f09940750da36f",
         arm64_linux:  "0c7348bb2f66973db28b3d10ab2fc414bb8b2238c2f13adfc7601d6464a2794f",
         x86_64_linux: "36ebb3107ff21045f333e839ffcd468a1a7872f7e25981b6de62164ba6111897"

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
