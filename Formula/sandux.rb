class Sandux < Formula
  desc "Isolated Linux boxes for AI agents"
  homepage "https://github.com/igarinpiano/sandux"
  version "2026.12.30.003"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-3f23217/sandux-macos.tar.gz"
      sha256 "4885fbcf83d42f3428d65c440605743dfa4bc67ef14efc4aa47964a646a5f8d3"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-3f23217/sandux-macos.tar.gz"
      sha256 "4885fbcf83d42f3428d65c440605743dfa4bc67ef14efc4aa47964a646a5f8d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-3f23217/sandux-linux-aarch64.tar.gz"
      sha256 "52b4f09670ae3efe008dbde084a7e50d471618a06aaad47813fd73e07fa2b676"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-3f23217/sandux-linux-x86_64.tar.gz"
      sha256 "eae9a66a4d43498671bf31f5e0a7bd18c4f4dc293088e7e3478b1f060ca87774"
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
