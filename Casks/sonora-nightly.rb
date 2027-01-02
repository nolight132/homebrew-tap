cask "sonora-nightly" do
  version "1.0.0-nightly.20270102"
  sha256 "4b27c78776771faf2dcb43ec97b965dc5c978446446cc2cb9fff9e8e9f0dc953"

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
