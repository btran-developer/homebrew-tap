# Written by scripts/ship.sh of Beaky. Don't change it by hand.
cask "beaky" do
  version "2.6.0"
  sha256 "8e6408dbbda4babf70d0f23b5928d33507c6914cb36da2baeec4c3e06557e59b"

  url "https://github.com/btran-developer/Beaky/releases/download/v#{version}/Beaky.dmg"
  name "Beaky"
  desc "Clipboard manager that tidies what you copy and guards what is sensitive"
  homepage "https://github.com/btran-developer/Beaky"

  auto_updates true
  depends_on macos: :sonoma

  app "Beaky.app"

  # Beaky has a certificate of its own, and Apple hasn't checked it. macOS refuses to open such a download as long as it carries this mark.
  # Homebrew keeps this kind of block for taps like this one until 11 December 2027.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Beaky.app"]
  end

  uninstall quit: "app.beaky.Beaky"

  caveats <<~EOS
    Apple checks apps only for makers who pay a yearly fee, and Beaky doesn't.
    This install took away the mark that makes macOS stop such apps.
    Beaky updates itself, so "brew upgrade" leaves it alone.
  EOS
end
