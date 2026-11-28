class Skillup < Formula
  desc "Inspect and update installed AI agent skills"
  homepage "https://github.com/M1chlCZ/skill-updater"
  url "https://github.com/M1chlCZ/skill-updater/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "c57b0dde720c293a736993691be81e90a61a960e07f5d2e85256f1e0d720b1a3"
  license "MIT"

  depends_on "go" => :build
  uses_from_macos "git"

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    system "go", "build", *std_go_args, "./cmd/skillup"
  end

  test do
    assert_match "Usage: skillup", shell_output("#{bin}/skillup --help 2>&1")
  end
end
