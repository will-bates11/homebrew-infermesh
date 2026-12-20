class Infermesh < Formula
  desc "Peer-to-peer mesh that routes LLM requests across your machines"
  homepage "https://github.com/will-bates11/infermesh"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.0/infermesh-macos-aarch64.tar.gz"
      sha256 "d43d96bfb4a4297a835a28821114986a0c9884b88954922ee5f06913c66cf134"
    end
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.0/infermesh-macos-x86_64.tar.gz"
      sha256 "891bfd1657fc593a90dd5cbb0c6b6e19681fd1bf5dc344e3e39b03e6ef929214"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/will-bates11/infermesh/releases/download/v0.1.0/infermesh-linux-x86_64.tar.gz"
      sha256 "c00f7efdea32ec0fb0998e7c341d1e8458f9727ee2cee2cb126d6c1dcc610157"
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
