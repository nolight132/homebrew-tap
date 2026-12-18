cask "sonora-nightly" do
  version "0.54.0-nightly.20261218"
  sha256 "2972a162febb32a270d87477149b9187bb2a1a5129f7cfab7285bf98c17a4d1c"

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
