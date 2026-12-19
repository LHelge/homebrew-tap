class Wirebug < Formula
  desc "Text-defined electrical schematics and wiring harnesses"
  homepage "https://github.com/LHelge/wirebug"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/LHelge/wirebug/releases/download/v0.2.2/wirebug-macos-aarch64"
      sha256 "ddde5c7f77ee6bf4e53d241d8d91ecb1e016eec200201bdab081318d0ccb6768"
    end
    on_intel do
      url "https://github.com/LHelge/wirebug/releases/download/v0.2.2/wirebug-macos-x86_64"
      sha256 "919de7c4f663657bf0b853c371e52e5bd0527bf86bc18b16b1329174277a303d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/LHelge/wirebug/releases/download/v0.2.2/wirebug-linux-x86_64"
      sha256 "3beaf4774be1d6f0b361116976a2dedc36e0397728928509264d0ad9c01317ba"
    end
  end

  def install
    bin.install Dir["wirebug-*"].first => "wirebug"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wirebug --version")
  end
end
