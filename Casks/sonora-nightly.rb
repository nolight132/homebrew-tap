cask "sonora-nightly" do
  version "0.51.1-nightly.20261204"
  sha256 "6522cdf9580feabb4c95b52f86a8735785d1de5c0b969cb17832cd18e8e8dab9"

  url "https://github.com/sonorahq/sonora/releases/download/nightly-build/sonora-nightly-macos.dmg"
  name "Sonora Nightly"
  desc "A native, familiar music streaming client (nightly)"
  homepage "https://github.com/sonorahq/sonora"

  conflicts_with cask: "sonora"
  depends_on macos: :big_sur

  app "Sonora.app"
  binary "#{appdir}/Sonora.app/Contents/MacOS/sonora"
  bash_completion "#{appdir}/Sonora.app/Contents/Resources/completions/sonora.bash"
  fish_completion "#{appdir}/Sonora.app/Contents/Resources/completions/sonora.fish"
  zsh_completion "#{appdir}/Sonora.app/Contents/Resources/completions/_sonora"

  zap trash: [
    "~/Library/Application Support/sonora",
    "~/Library/Caches/sonora",
  ]

  caveats <<~EOS
    The sonorahq/sonora nightly workflow updates this cask after every nightly build.
  EOS
end
