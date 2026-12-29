class Sandux < Formula
  desc "Isolated Linux boxes for AI agents"
  homepage "https://github.com/igarinpiano/sandux"
  version "2026.12.29.1800"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-4ea8cf1/sandux-macos.tar.gz"
      sha256 "c02467bbd1d59ec08f260c045d33c1dc63a5b8e1ab091aae068e275c166f4044"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-4ea8cf1/sandux-macos.tar.gz"
      sha256 "c02467bbd1d59ec08f260c045d33c1dc63a5b8e1ab091aae068e275c166f4044"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-4ea8cf1/sandux-linux-aarch64.tar.gz"
      sha256 "817e11a0357876efad90ebaa91a8bd930ec7c43015a995dba858cd962328c4c7"
    end
    on_intel do
      url "https://github.com/igarinpiano/sandux/releases/download/20261229-4ea8cf1/sandux-linux-x86_64.tar.gz"
      sha256 "53ff0cd47f7cde5c97f8088608241d7ce3dd8b80b001bee97c2d51e686923f75"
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
