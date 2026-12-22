class Wirebug < Formula
  desc "Text-defined electrical schematics and wiring harnesses"
  homepage "https://github.com/LHelge/wirebug"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/LHelge/wirebug/releases/download/v0.4.0/wirebug-macos-aarch64"
      sha256 "9a694e408abc78c81d37257765481119826f7dc654436fa7482e714ba003629a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/LHelge/wirebug/releases/download/v0.4.0/wirebug-linux-x86_64"
      sha256 "a573d3dcbb5aa0051cef45331f47a28b55007d429fc2e9c10dcad9a69b86a495"
    end
    on_arm do
      url "https://github.com/LHelge/wirebug/releases/download/v0.4.0/wirebug-linux-aarch64"
      sha256 "bdd3e45bd83d7418728de2da275ec24abea3f9184ffd4601a5dbf621b6d4e1d0"
    end
  end

  def install
    bin.install Dir["wirebug-*"].first => "wirebug"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wirebug --version")
  end
end
