class Hammerkit < Formula
  desc "Containerized build tool with incremental caching"
  homepage "https://hammerkit.dev"
  license "MIT"
  version_scheme 1
  head "https://github.com/no0dles/hammerkit"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/no0dles/hammerkit/releases/download/v2.1.0/hammerkit-macos-arm64"
      sha256 "e7ef13446b4a39233434596c1b32d5fa29d806fd3d5f9230eb51961023920ce7"
    else
      url "https://github.com/no0dles/hammerkit/releases/download/v2.1.0/hammerkit-macos-x64"
      sha256 "4fe32b69a74a2198329c5ec81cc207607784e8cc17a2b480858edf5f58fba38e"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/no0dles/hammerkit/releases/download/v2.1.0/hammerkit-linux-arm64"
      sha256 "deb7d11214f92482b695df832ef1715a2332aad87c7a3bdf3adc8f59d975e83f"
    else
      url "https://github.com/no0dles/hammerkit/releases/download/v2.1.0/hammerkit-linux-x64"
      sha256 "12b737264a2023905d1b1a8f148dab6f0b089f202e79fc70509d1b3a230c0d01"
    end
  end

  def install
    os = OS.mac? ? "macos" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    bin.install "hammerkit-#{os}-#{arch}" => "hammerkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hammerkit --version")
  end
end
