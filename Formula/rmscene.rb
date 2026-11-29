# typed: false
# frozen_string_literal: true

class Rmscene < Formula
  desc "Pure-Go reMarkable .rm v6/v5 reader/writer, Markdown <-> .rm converter, and SVG renderer"
  homepage "https://github.com/ghchinoy/go-rmscene"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ghchinoy/go-rmscene/releases/download/v0.3.0/go-rmscene_v0.3.0_darwin_arm64.tar.gz"
      sha256 "dd6ecb50b84796433db7220da1c9278fffae68680071056924696fa31f821ddf"
    else
      url "https://github.com/ghchinoy/go-rmscene/releases/download/v0.3.0/go-rmscene_v0.3.0_darwin_amd64.tar.gz"
      sha256 "04cc8f3edcc9f915827300d05a497589e0b7e6e298a6f46624685c3f3be53be5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ghchinoy/go-rmscene/releases/download/v0.3.0/go-rmscene_v0.3.0_linux_arm64.tar.gz"
      sha256 "c559d75a167fe28b2bd60f594c72dab5e3b3499ebe00dff675c3f0999c80ba38"
    else
      url "https://github.com/ghchinoy/go-rmscene/releases/download/v0.3.0/go-rmscene_v0.3.0_linux_amd64.tar.gz"
      sha256 "80440c3d80cd06c026a49f9ba5e89c9df85ad25534b8e3d20b09aee6be2dd49d"
    end
  end

  def install
    bin.install "rmscene"
  end

  test do
    assert_match "rmscene v0.3.0", shell_output("#{bin}/rmscene --version")
    (testpath/"note.md").write("# Hello\n- [ ] Task\n")
    system bin/"rmscene", "from-markdown", "--out", testpath/"note.rm", testpath/"note.md"
    assert_match "- [ ] Task", shell_output("#{bin}/rmscene markdown #{testpath}/note.rm")
  end
end
