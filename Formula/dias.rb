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
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.2/dias-0.2.2-darwin-arm64.tar.gz"
      sha256 "f9e13d972d0bc531aaa2213bf9883300721508928c5dc92830372001523f85d1"
    end
    on_intel do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.2/dias-0.2.2-darwin-x64.tar.gz"
      sha256 "7f1cb0b75cd0a113901a57f89f47f09a31eb541d02430b5bf3890e9f1f21230f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.2/dias-0.2.2-linux-arm64.tar.gz"
      sha256 "f0b2a48420600d9d655e0bf5e1ad112d5536f7291b1c8a4edfc7b74803b6bd0e"
    end
    on_intel do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.2/dias-0.2.2-linux-x64.tar.gz"
      sha256 "d07aa520c0bab0713a68ee1762857501ccafd995838be076c6426f95eddbfdce"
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
