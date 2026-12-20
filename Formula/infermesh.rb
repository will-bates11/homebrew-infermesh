class Infermesh < Formula
  desc "Peer-to-peer mesh that routes LLM requests across your machines"
  homepage "https://github.com/will-bates11/infermesh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.1/infermesh-macos-aarch64.tar.gz"
      sha256 "e11c9b58fda0d632642884faf7bab65eee9f4f1c4af769dab336428890a102bf"
    end
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.1/infermesh-macos-x86_64.tar.gz"
      sha256 "0a42663046b196fad04a2f8d2934c4dcd120c4123ab7c3ee43c81656e6dde53b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.1/infermesh-linux-x86_64.tar.gz"
      sha256 "6413d6c06d3f4bb998476128e7ac6543edaa9468a23973bbc579c692a23f3976"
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
