class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sockel12/fracht/releases/download/v0.3.0/fracht-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "43076fd4158752a667fc795f632ae0e01db101ba3331ba7f628f99d5004150b0"
    end
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.3.0/fracht-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "2404141da7e06461932d0e015e735406e18644eb779d802ff25fb6a2f7579f4e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.3.0/fracht-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "200102a7d108127625a0c62ff3e4848418caa1e2c17ea0ab546afd55c7fef37b"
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
