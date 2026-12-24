# .github/scripts/update-formula.sh rewrites the URLs and the sha256 values for each release.
class Dias < Formula
  desc "Command-line interface for Dias, a free map maker for travelers"
  homepage "https://dias.travel"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/julianbialowas/dias-cli/releases/download/v0.2.1/dias-0.2.1-darwin-arm64.tar.gz"
      sha256 "2b49bb057966542251bd8a20836cfc1c2d07968ae65ad04cfe9c86230c7da75d"
    end
    on_intel do
      url "https://github.com/julianbialowas/dias-cli/releases/download/v0.2.1/dias-0.2.1-darwin-x64.tar.gz"
      sha256 "6ed87d54a96636395414b54bcfca61943ee7656eb9b5c4a6fc53b7283c9e6854"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/julianbialowas/dias-cli/releases/download/v0.2.1/dias-0.2.1-linux-arm64.tar.gz"
      sha256 "eb82847ff24f15c112ff7e6b166a168e801b4b8b6004ed485264ac3d491a1cd3"
    end
    on_intel do
      url "https://github.com/julianbialowas/dias-cli/releases/download/v0.2.1/dias-0.2.1-linux-x64.tar.gz"
      sha256 "27a197c2082b79e54a53c17d8dfa342eca43cf0a61da8b15d1e6c5cd962ef0c6"
    end
  end

  def install
    bin.install "dias"
  end

  test do
    ENV["DIAS_CONFIG_DIR"] = testpath/"config"
    ENV["DIAS_NO_KEYCHAIN"] = "1"
    assert_match "dias #{version}", shell_output("#{bin}/dias --version --format text")
    # Exit code 4: not signed in. It needs no network and no account.
    assert_match "not_signed_in", shell_output("#{bin}/dias whoami --json", 4)
  end
end
