# Written by scripts/update-formula.sh; change that file, not this one.
class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sockel12/fracht/releases/download/v0.1.0/fracht-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "50a88a1ba922539b8501c19f74f5ad69c6102ce57a275c238dde1644c96cf6bd"
    end
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.1.0/fracht-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "6d1cf915705305010622b443e88f3210ce4b8f7584686dc43ee8d731a6c0bb93"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.1.0/fracht-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c2316398936db67a73241ee28133dd991adcd9ce599ae23c19a398af6ee9c871"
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
