class Hammerkit < Formula
  desc "Containerized build tool with incremental caching"
  homepage "https://hammerkit.dev"
  license "MIT"
  version_scheme 1
  head "https://github.com/no0dles/hammerkit"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/no0dles/hammerkit/releases/download/v2.1.1/hammerkit-macos-arm64"
      sha256 "d2be524458f61675f3eb8207f61e9a58453b52c058aeade0229adf421407d410"
    else
      url "https://github.com/no0dles/hammerkit/releases/download/v2.1.1/hammerkit-macos-x64"
      sha256 "c42791e416273317296b9750681e6d55b91258216ddfcc22f3904a52dea1e674"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/no0dles/hammerkit/releases/download/v2.1.1/hammerkit-linux-arm64"
      sha256 "b2a293ca23ea4342af9a72483ca64ba6b10ede059da5dc8c06261aa07914fb38"
    else
      url "https://github.com/no0dles/hammerkit/releases/download/v2.1.1/hammerkit-linux-x64"
      sha256 "3f01f99f16fa04340b1b01fac71ea73a30c645587af687b5aa00772118c48eb1"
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
