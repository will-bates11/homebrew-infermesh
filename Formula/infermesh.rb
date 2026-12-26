class Infermesh < Formula
  desc "Peer-to-peer mesh that routes LLM requests across your machines"
  homepage "https://github.com/will-bates11/infermesh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.4/infermesh-macos-aarch64.tar.gz"
      sha256 "70416e1250217e610a1d89f994a50148a12e316815df59221206803d250f781e"
    end
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.4/infermesh-macos-x86_64.tar.gz"
      sha256 "8c790e4fa873a70a87fffbfea8458319c60e4a8a485c53f02781d05e885cff15"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.4/infermesh-linux-x86_64.tar.gz"
      sha256 "c7143a6e7e4a1af652208fcec1d0b100380dcd11a7adb4e6a41407275902b679"
    end
  end

  def install
    odie "No prebuilt infermesh binary for this platform; build from source." unless (buildpath/"infermesh").exist?
    bin.install "infermesh"
    generate_completions_from_executable(bin/"infermesh", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infermesh --version")
  end
end
