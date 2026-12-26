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
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.4/dias-0.2.4-darwin-arm64.tar.gz"
      sha256 "8377468f3b3027c39c30c54ca2c7a9b055157febae4447ef5dd5105bf43420d4"
    end
    on_intel do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.4/dias-0.2.4-darwin-x64.tar.gz"
      sha256 "c9159ef09ee11bd7918b5bf8fe992a72e9457c48c13539549e20045f1980f0b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.4/dias-0.2.4-linux-arm64.tar.gz"
      sha256 "5f7f437fe37026324e6f6ec43976010f5c60ec1390d4f573eabeb9a9b88dd849"
    end
    on_intel do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.4/dias-0.2.4-linux-x64.tar.gz"
      sha256 "867ee005279c77cd66fbae64a015097ecc9809d5b573defa7a3742e59408c140"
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
