# Written by scripts/ship.sh of FXer. Don't change it by hand.
cask "fxer" do
  version "0.13.0"
  sha256 "2c30d9b20f1793bf3505fcacee1d5ffc082dc032e48ede40f384c071a8400869"

  url "https://github.com/btran-developer/fxer/releases/download/v#{version}/FXer.dmg"
  name "FXer"
  desc "File manager for developers that understands projects"
  homepage "https://github.com/btran-developer/fxer"

  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "FXer.app"

  # FXer has a certificate of its own, and Apple hasn't checked it. macOS refuses to open such a download as long as it carries this mark.
  # Homebrew keeps this kind of block for taps like this one until 11 December 2027.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/FXer.app"]
  end

  uninstall quit: "dev.btran.fxer"

  caveats <<~EOS
    Apple checks apps only for makers who pay a yearly fee, and FXer doesn't.
    This install took away the mark that makes macOS stop such apps.
    FXer updates itself, so "brew upgrade" leaves it alone.
  EOS
end
