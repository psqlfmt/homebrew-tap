class Psqlfmt < Formula
  desc "Opinionated PostgreSQL SQL formatter"
  homepage "https://github.com/psqlfmt/psqlfmt"
  url "https://static.crates.io/crates/psqlfmt/psqlfmt-0.1.0.crate"
  sha256 "f0e652994b2871551f68fd4f14daffc97e346745b71928fe26dc9415e48876c3"
  license "PostgreSQL"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    output = pipe_output("#{bin}/psqlfmt -", "select a,b from t where a=1 and b=2;", 0)
    assert_match "SELECT\n  a,\n  b\nFROM\n  t\nWHERE\n  a = 1\n  AND b = 2;\n", output
  end
end
