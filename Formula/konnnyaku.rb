class Konnnyaku < Formula
  desc "Local English and Japanese live captions with translation for macOS"
  homepage "https://github.com/konnta0/konnnyaku"
  url "https://github.com/konnta0/konnnyaku/releases/download/v0.1.2/konnnyaku-v0.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "0a1ed3e01ade2f3e365034ac0be916a4f05d50f9ead2605b3510fa2fe8a7479a"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "konnnyaku"
    doc.install "README.md", "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      Download the models once (about 2.5 GB):
        konnnyaku setup

      Models and captions are kept in:
        ~/Library/Application Support/konnnyaku

      Capturing another app's audio needs System Audio Recording permission
      for the terminal you start konnnyaku from.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/konnnyaku --version")
  end
end
