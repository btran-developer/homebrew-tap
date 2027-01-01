# Written by scripts/ship.sh of FXer. Don't change it by hand.
cask "fxer" do
  version "0.14.0"
  sha256 "a8decb3f1dc32b3064715a5b31e9ed67dc70995a7ef3c2975433105e958bfe37"

  url "https://github.com/btran-developer/fxer/releases/download/v#{version}/FXer.dmg"
  name "FXer"
  desc "File manager for developers that understands projects"
  homepage "https://github.com/btran-developer/fxer"

  auto_updates true
  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "FXer.app"

  # FXer has a certificate of its own, and Apple hasn't checked it. macOS refuses to open such a download as long as it carries this mark.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/FXer.app"]
  end

  uninstall quit: "dev.btran.fxer"

  caveats <<~EOS
    Apple checks apps only for makers who pay a yearly fee, and FXer doesn't.
    This install took away the mark that makes macOS stop such apps.
    FXer updates itself, so "brew upgrade" leaves it alone.
  EOS
end
