cask "sonora" do
  version "1.0.0"
  sha256 "295b72c4e98a95735fb541cd77040a4173d9c3c502f8af905e4a5e2a07758bcf"

  url "https://github.com/sonorahq/sonora/releases/download/v#{version}/sonora-v#{version}-macos.dmg"
  name "Sonora"
  desc "A native, familiar music streaming client"
  homepage "https://github.com/sonorahq/sonora"

  conflicts_with cask: "sonora-nightly"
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
end
