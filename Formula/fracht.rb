class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sockel12/fracht/releases/download/v0.6.0/fracht-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "a20aca74690e15dbd299a0fb65db31bddede2d86cb889d987f995a3c3546c7f6"
    end
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.6.0/fracht-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "cd1c6cd11fcb358b5ea64fe6f52692cbac7717acb2ff7ea16363a207122114d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sockel12/fracht/releases/download/v0.6.0/fracht-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2b144c314cfa5bcfb000de9b6079f3a170f2fa451905f7c3709845f7eac11523"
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
