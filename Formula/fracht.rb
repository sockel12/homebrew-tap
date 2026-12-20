class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sockel12/fracht/releases/download/v0.2.0/fracht-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "83d62b3202640abf6f279da67dc2816dcb86ca448d05ef857ffdff6a0d16963e"
    end
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.2.0/fracht-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "f9a7f63a93c5e9523e143b26bcc17ed4982451fe31a5b4cbde65f67b8b65ee02"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.2.0/fracht-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5b94a85537c9a21e31a7e8c774f82b4f5f4b3a487cd549cb460a27e4b2473f5e"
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
