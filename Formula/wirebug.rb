class Wirebug < Formula
  desc "Text-defined electrical schematics and wiring harnesses"
  homepage "https://github.com/LHelge/wirebug"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/LHelge/wirebug/releases/download/v0.2.3/wirebug-macos-aarch64"
      sha256 "fc0f1a6215a46ff0408f2c7ddfbb15a8ce8b640217f7de3f50f73fa8e576647c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/LHelge/wirebug/releases/download/v0.2.3/wirebug-linux-x86_64"
      sha256 "a9b3d94f4e96452b1421645d1545116efa9012dbcf8dc027ed48ecddd28aa748"
    end
    on_arm do
      url "https://github.com/LHelge/wirebug/releases/download/v0.2.3/wirebug-linux-aarch64"
      sha256 "7b9ecb8ca758be72e7e41ad1a9eb5cdc401dca62a2e07f757429bc4a7be2838c"
    end
  end

  def install
    bin.install Dir["wirebug-*"].first => "wirebug"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wirebug --version")
  end
end
