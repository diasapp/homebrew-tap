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
      url "https://github.com/julianbialowas/dias-cli/releases/download/v0.2.0/dias-0.2.0-darwin-arm64.tar.gz"
      sha256 "727f4398bf6fbe1ceb8d35543cd940522e129a0483fea00833f3b15d3cd26b42"
    end
    on_intel do
      url "https://github.com/julianbialowas/dias-cli/releases/download/v0.2.0/dias-0.2.0-darwin-x64.tar.gz"
      sha256 "54835ede29f4a599a4a92d74d90a3c9f3762ecbad694f082e1863931aac2d81f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/julianbialowas/dias-cli/releases/download/v0.2.0/dias-0.2.0-linux-arm64.tar.gz"
      sha256 "ea69cfcbb43a9ff807d6df66c4f96352f0c536f0fcbd6f1326a4af97ec222043"
    end
    on_intel do
      url "https://github.com/julianbialowas/dias-cli/releases/download/v0.2.0/dias-0.2.0-linux-x64.tar.gz"
      sha256 "d089e6089089a7177d9d82d5ebc7e72d74f6f07e92a8ffeb3ccb4c570d8937e0"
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
