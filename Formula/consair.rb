class Consair < Formula
  desc "A Lisp interpreter written in Rust"
  homepage "https://github.com/tsmarsh/consair"
  url "https://github.com/tsmarsh/consair/archive/refs/tags/v0.1.0.tar.gz"
  sha256 ""
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "consair", shell_output("#{bin}/cons --version")
  end
end
