class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sockel12/fracht/releases/download/v0.1.1/fracht-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "ad4ba2cd97d14f62625468d03cba7cff5375c4dc72534278a8e6a0c6d4dd9296"
    end
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.1.1/fracht-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "ea2889bf91ebb3b0aa73fd6d1c4591f55462c18a35f84d0fb2bdb6840f5dc634"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.1.1/fracht-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dd4fd714e4dcd2325f6cac9e98ab54af41618838665b8e66135abb16d970b7c5"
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
