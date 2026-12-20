class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sockel12/fracht/releases/download/v0.4.0/fracht-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "239c57c6789a21620cfc976b80b642251c89c9b9992fad9bbae47d51e3c8f8a5"
    end
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.4.0/fracht-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b5728fb769629deeee84c15a74e37e6ef3923c237195727a4dc3661127776ea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.4.0/fracht-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3534406f72f2b8ce4192622a4432ed07b4c96842d1d5490292326d08893c30c"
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
