class HelixCustom < Formula
  desc "Helix editor with automatic reload and formatting on save"
  homepage "https://github.com/jkeddari/helix"
  version "25.07.1-custom.1"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jkeddari/helix/releases/download/custom-25.07.1-1/helix-custom-aarch64-macos.tar.xz"
      sha256 "b047ca6cc900978ef70942b697cc925e7c9dbf864569199046952537b617ec72"
    end
    on_intel do
      url "https://github.com/jkeddari/helix/releases/download/custom-25.07.1-1/helix-custom-x86_64-macos.tar.xz"
      sha256 "e02f31f02e993ee44324050d447e731c6883ca16d7437b177108bdf65cd2781f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jkeddari/helix/releases/download/custom-25.07.1-1/helix-custom-aarch64-linux.tar.xz"
      sha256 "3ddf5cb11e729c7f5e47a52b782e6a8bd56d4ae4d9643d217127657003288ec7"
    end
    on_intel do
      url "https://github.com/jkeddari/helix/releases/download/custom-25.07.1-1/helix-custom-x86_64-linux.tar.xz"
      sha256 "c841c10dd97b8f42c4550973819b891207fd106d1a30c0ca193ce3e163b6e0a1"
    end
  end

  conflicts_with "helix", because: "both install the hx executable"

  def install
    libexec.install "hx", "runtime"
    bin.install_symlink libexec/"hx"
  end

  test do
    assert_match "helix", shell_output("#{bin}/hx --version")
    assert_predicate libexec/"runtime/queries", :directory?
  end
end
