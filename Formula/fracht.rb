class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sockel12/fracht/releases/download/v0.6.1/fracht-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "534688b6655a6325c635cf25d4a955f31fb5701728c9b4dc62e2257aa4027809"
    end
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.6.1/fracht-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "bbe2733f896fe5a98f47c0c635cb5b245ac3d6e89dd9e53229110151b8b82a18"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.6.1/fracht-0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d8412b54743ac779990254e7dc33695cff8416df78278631fff0ed8f48b7d8e9"
    end
  end

  def install
    bin.install "fracht", "fracht-registry"
    prefix.install "LICENSE_MIT.txt", "LICENSE_APACHE.txt", "LICENSE_THIRD_PARTY.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fracht --version")
    system bin/"fracht", "new", "hello"
    assert_path_exists testpath/"hello/Fracht.toml"
  end
end
