class Infermesh < Formula
  desc "Peer-to-peer mesh that routes LLM requests across your machines"
  homepage "https://github.com/will-bates11/infermesh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.3/infermesh-macos-aarch64.tar.gz"
      sha256 "36b57744ad18670bc06e359298c60749d391fdc98ac0949e6b3427001da432e5"
    end
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.3/infermesh-macos-x86_64.tar.gz"
      sha256 "2f8b0341d861bc67562e2da83c5a9737db3d1dbc82c16fe4f9c38898f45ba1ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.3/infermesh-linux-x86_64.tar.gz"
      sha256 "71ab76a55b0ed9f38403bd6764c4bba4bc0070372a34c8d20bfe3b11dd944929"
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
