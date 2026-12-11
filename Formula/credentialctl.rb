# typed: false
# frozen_string_literal: true

class Credentialctl < Formula
  desc "C2PA Content Credentials validation and inspection tool with interactive TUI"
  homepage "https://github.com/ghchinoy/credentialctl"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ghchinoy/credentialctl/releases/download/v0.3.1/credentialctl_0.3.1_darwin_arm64.tar.gz"
      sha256 "db9a3b0dbc550bf30c1c8d6207ce346da6426ed18b4e3d66de8aebed4c644c94"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/ghchinoy/credentialctl/releases/download/v0.3.1/credentialctl_0.3.1_linux_amd64.tar.gz"
      sha256 "91522cb3f6dc881987c0898650d8fa05a46e02607edc541100038d7892da9e73"
    end
  end

  def install
    bin.install "credentialctl"
    if OS.mac?
      lib.install "libcredentio_c.dylib"
    elsif OS.linux?
      lib.install "libcredentio_c.so"
    end
  end

  test do
    assert_match "credentialctl version", shell_output("#{bin}/credentialctl --version")
  end
end
