class Sandux < Formula
  desc "Isolated Linux boxes for AI agents"
  homepage "https://github.com/igarinpiano/sandux"
  version "2026.12.29.1512"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-ea6e8ba/sandux-macos.tar.gz"
      sha256 "c6d11183716b41f9e6cb02c5ef3c7635d9d52c1765d4695d6f056d45706a2a25"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-ea6e8ba/sandux-macos.tar.gz"
      sha256 "c6d11183716b41f9e6cb02c5ef3c7635d9d52c1765d4695d6f056d45706a2a25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-ea6e8ba/sandux-linux-aarch64.tar.gz"
      sha256 "c542ea79dc4ee12307fc84e709e84f894c82a8c53d81771ff9550f0505334753"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-ea6e8ba/sandux-linux-x86_64.tar.gz"
      sha256 "83f0c3192d71e2f7d010f9b513d2612386daf304fc5ea94622a41609eb4103d8"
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
