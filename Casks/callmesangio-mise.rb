cask "callmesangio-mise" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "2026.12.20"
  sha256 arm:          "881716df951c7cede8408874593cf63aa79f7eed4fdaf2894d2ba31b711dfe17",
         intel:        "274908b517acd03b07edea5c8a9308103a142ce1b87e02e693ed01ccef558614",
         arm64_linux:  "4eec699b752a7c4617e691396c76016acafae6f4b7c639894c67a211bb2d8376",
         x86_64_linux: "7ab7c2724fd88b9334e1ee51d8de32953bf98e46798769a6e8dd715102d532e4"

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
