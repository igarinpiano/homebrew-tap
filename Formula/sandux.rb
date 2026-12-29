class Sandux < Formula
  desc "Isolated Linux boxes for AI agents"
  homepage "https://github.com/igarinpiano/sandux"
  version "2026.12.30.854"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261230-699a697/sandux-macos.tar.gz"
      sha256 "5085b02231298171fc4677a00833f06dc46f3c09b915c0d2ea799b360cb23cdb"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261230-699a697/sandux-macos.tar.gz"
      sha256 "5085b02231298171fc4677a00833f06dc46f3c09b915c0d2ea799b360cb23cdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261230-699a697/sandux-linux-aarch64.tar.gz"
      sha256 "840c9d71ce2090059d423d4593d8672df09323bca22277c19407fb733d48a13b"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261230-699a697/sandux-linux-x86_64.tar.gz"
      sha256 "5607241de5189b4003f5e6e93d48ae0934fd2f1f3d90e1af53abb8c3f679e45d"
    end
  end

  def install
    bin.install "sandux"
    prefix.install Dir["LICENSE*"], "NOTICE"
  end

  def caveats
    <<~EOS
      Boxes run with Apple container, Docker or Podman, which you install yourself:
        https://github.com/igarinpiano/sandux#readme
      Then get the box image with: sandux pull

      brew uninstall leaves boxes and images. To delete those too, run this first: sandux uninstall
    EOS
  end

  test do
    assert_match(/^sandux \h{7}/, shell_output("#{bin}/sandux version"))
  end
end
