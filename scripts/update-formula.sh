#!/bin/sh
# Writes Formula/fracht.rb for a published fracht release.
#
#   scripts/update-formula.sh <version> [SHA256SUMS file]
#
# Without a file, the checksums are read from the release on GitHub.
set -eu

version=$1
releases="https://github.com/sockel12/fracht/releases/download/v$version"
cd "$(dirname "$0")/.."

if [ $# -ge 2 ]; then
    sums=$(cat "$2")
else
    sums=$(curl --fail --silent --show-error --location "$releases/SHA256SUMS")
fi

sha256() {
    sum=$(printf '%s\n' "$sums" | awk -v file="fracht-$version-$1.tar.gz" '$2 == file { print $1 }')
    if [ -z "$sum" ]; then
        echo "no checksum for $1 in SHA256SUMS of $version" >&2
        exit 1
    fi
    printf '%s' "$sum"
}

macos_arm=$(sha256 aarch64-apple-darwin)
macos_intel=$(sha256 x86_64-apple-darwin)
linux_intel=$(sha256 x86_64-unknown-linux-musl)

cat > Formula/fracht.rb <<FORMULA
# Written by scripts/update-formula.sh; change that file, not this one.
class Fracht < Formula
  desc "Cargo-like package manager and build tool for C++"
  homepage "https://github.com/sockel12/fracht"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "$releases/fracht-$version-aarch64-apple-darwin.tar.gz"
      sha256 "$macos_arm"
    end
    on_intel do
      url "$releases/fracht-$version-x86_64-apple-darwin.tar.gz"
      sha256 "$macos_intel"
    end
  end

  on_linux do
    on_intel do
      url "$releases/fracht-$version-x86_64-unknown-linux-musl.tar.gz"
      sha256 "$linux_intel"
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
FORMULA
echo "Formula/fracht.rb is now at $version"
