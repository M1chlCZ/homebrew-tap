class Skillup < Formula
  desc "Inspect and update installed AI agent skills"
  homepage "https://github.com/M1chlCZ/skill-updater"
  url "https://github.com/M1chlCZ/skill-updater/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "d79a4706bdb9f93ea6e4d72a5a88dfab1d71eda1afc2dc160ce3c8623e9ca97e"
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
