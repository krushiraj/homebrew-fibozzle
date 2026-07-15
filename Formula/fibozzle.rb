class Fibozzle < Formula
  desc "Fibonacci twist on 2048 for the terminal"
  homepage "https://github.com/krushiraj/fibozzle-rust"
  url "https://github.com/krushiraj/fibozzle-rust/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "61d1baf67da85e3d8fa009123543c6e469630a2bd36dcdc1c642dd138158c272"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_path_exists bin/"fibozzle"
  end
end
