class Collie < Formula
  desc "Run, watch and stop project processes shared by you and your coding agents"
  homepage "https://github.com/Clawiste/collie"
  # A git checkout, not the source tarball: build.rs stamps the commit into the binary, and two
  # daemons compare it before one runs work for the other.
  url "https://github.com/Clawiste/collie.git",
      tag:      "v0.2.0",
      revision: "c47b72f090bb337943af8510dbc02a70fdd8e7dd"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/Clawiste/collie.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/collie --version")
  end
end
