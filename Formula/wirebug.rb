class Wirebug < Formula
  desc "Text-defined electrical schematics and wiring harnesses"
  homepage "https://github.com/LHelge/wirebug"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/LHelge/wirebug/releases/download/v0.3.0/wirebug-macos-aarch64"
      sha256 "e7c46740a89ccc66d47426e09c71b44e2a01e93eea84da33b93f79df41f998d1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/LHelge/wirebug/releases/download/v0.3.0/wirebug-linux-x86_64"
      sha256 "70aa1fcfc40f797609baaa1c99434f45c1915f3dd6871841a67a53cf4ec45516"
    end
    on_arm do
      url "https://github.com/LHelge/wirebug/releases/download/v0.3.0/wirebug-linux-aarch64"
      sha256 "a1cce10172eb2c06a7341b1f112b3f1be0d230c36034251aeb820b58ec3c6b9e"
    end
  end

  def install
    bin.install Dir["wirebug-*"].first => "wirebug"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wirebug --version")
  end
end
