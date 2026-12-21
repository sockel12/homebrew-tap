class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sockel12/fracht/releases/download/v0.5.0/fracht-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "35cd0e77b3e7065747f36f13c8c23e43871d660e377db901709665c800f47f51"
    end
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.5.0/fracht-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "a35e9f828b24934d44416c5f028410787b89f37b55f3e7d75d5a3aa272af8d24"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.5.0/fracht-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "067da39b46d5abc59120fc1f5af7ad9ad8e3c3c09181e1eb651b8cf1c4d3b7b3"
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
