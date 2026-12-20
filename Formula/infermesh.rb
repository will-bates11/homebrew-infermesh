class Infermesh < Formula
  desc "Peer-to-peer mesh that routes LLM requests across your machines"
  homepage "https://github.com/will-bates11/infermesh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.2/infermesh-macos-aarch64.tar.gz"
      sha256 "5e2635ff0022b98232b0e62a5c245b879c4486b8c2bdecf9c2fe494f74811b18"
    end
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.2/infermesh-macos-x86_64.tar.gz"
      sha256 "f8579f95fe41537965bcc567ca0fc525a898d4ba475b5de7de59e11f3a252c4a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.2/infermesh-linux-x86_64.tar.gz"
      sha256 "fa10dc23d0cb807ed5b2391c2928c9be5ab17651ae3185990ea9f2d111513ec7"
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
