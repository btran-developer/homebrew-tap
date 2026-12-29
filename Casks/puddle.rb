# Written by scripts/ship.sh of Puddle. Don't change it by hand.
cask "puddle" do
  version "0.1.0"
  sha256 "a2394a803588d197b73fb27ff7f57bec866aa8129b462634d4cc5bf8dffc0ff0"

  url "https://github.com/btran-developer/puddle/releases/download/v#{version}/Puddle.dmg"
  name "Puddle"
  desc "Menu bar app that picks up screenshots and clears the ones you don't keep"
  homepage "https://github.com/btran-developer/puddle"

  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "Puddle.app"

  # Puddle has a certificate of its own, and Apple hasn't checked it. macOS refuses to open such a download as long as it carries this mark.
  # Homebrew keeps this kind of block for taps like this one until 11 December 2027.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Puddle.app"]
  end

  uninstall quit: "dev.btran.puddle"

  caveats <<~EOS
    Apple checks apps only for makers who pay a yearly fee, and Puddle doesn't.
    This install took away the mark that makes macOS stop such apps.
    Puddle updates itself, so "brew upgrade" leaves it alone.
  EOS
end
