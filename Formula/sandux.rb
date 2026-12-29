class Sandux < Formula
  desc "Isolated Linux boxes for AI agents"
  homepage "https://github.com/igarinpiano/sandux"
  version "2026.12.30.835"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261230-8ee2d47/sandux-macos.tar.gz"
      sha256 "c7471570e3274c7311852fdb338d3d76f37b0b2392201d954080fb91d9f121c0"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261230-8ee2d47/sandux-macos.tar.gz"
      sha256 "c7471570e3274c7311852fdb338d3d76f37b0b2392201d954080fb91d9f121c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261230-8ee2d47/sandux-linux-aarch64.tar.gz"
      sha256 "6b57008487d6cca3ce1aced66a3c58acb005fd6dc4dcac7ea81c4934b60b18a9"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261230-8ee2d47/sandux-linux-x86_64.tar.gz"
      sha256 "bd26346923e0ee3173b54a7dab99b95d79e047e87fa21e271d1be7e21aa85223"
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
