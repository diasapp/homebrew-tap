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
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.3/dias-0.2.3-darwin-arm64.tar.gz"
      sha256 "ab308a77f59f5f3b6917021d38935947c3896efba0526c63134a1778037ff1ae"
    end
    on_intel do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.3/dias-0.2.3-darwin-x64.tar.gz"
      sha256 "1415f96a3aef0c9e263cd539250f3cd60f935ecd7e55ae0565b079a39c055b0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.3/dias-0.2.3-linux-arm64.tar.gz"
      sha256 "e17809d1f9589ec5cb3d8efd13500f8026f107ebbfd69b9997026b3d6bb9b8a3"
    end
    on_intel do
      url "https://github.com/diasapp/dias-cli/releases/download/v0.2.3/dias-0.2.3-linux-x64.tar.gz"
      sha256 "98903b0e6f9f9a7b5dc11990cbd64859464272c10ea2d433e39921bf4d42584b"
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
