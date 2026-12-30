class Skillview < Formula
  desc "Terminal UI and CLI for browsing and managing GitHub CLI skills"
  homepage "https://skillview.dev/"
  license "MIT"

  depends_on "gh"

  on_macos do
    odie "SkillView currently supports Apple Silicon Macs only." unless Hardware::CPU.arm?

    url "https://github.com/harder/gh-skillview/releases/download/v1.1.2/skillview-darwin-arm64"
    sha256 "c8258cbf59fb3bca2d6d0f472bece29d6d9f0baf3daf5dc09d538f4bad660c24"
  end

  on_linux do
    odie "SkillView currently supports x86_64 Linux only." unless Hardware::CPU.intel?

    url "https://github.com/harder/gh-skillview/releases/download/v1.1.2/skillview-linux-amd64"
    sha256 "0af480fa637935830c48ca200bb24875613b4b6374f01c880f725855cd014663"
  end

  def install
    asset = OS.mac? ? "skillview-darwin-arm64" : "skillview-linux-amd64"
    bin.install asset => "skillview"
  end

  test do
    assert_match "1.1.2", shell_output("#{bin}/skillview --version")
  end
end
