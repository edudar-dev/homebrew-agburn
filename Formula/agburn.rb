class Agburn < Formula
  desc "Per-session cost and token usage for AI coding agents"
  homepage "https://github.com/edudar/agburn"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edudar/agburn/releases/download/v#{version}/agburn-#{version}-macos-arm64.tar.gz"
      sha256 "96a7c1eccde77e78f8a2c4256632a10dd0690019c37a1ce85727c3f07f036df2"
    end

    on_intel do
      url "https://github.com/edudar/agburn/releases/download/v#{version}/agburn-#{version}-macos-x64.tar.gz"
      sha256 "a4b53825aeb42f2d31cad3e906af0837e8aba3ff54c81c2a3bb6eac17bb8997a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar/agburn/releases/download/v#{version}/agburn-#{version}-linux-arm64.tar.gz"
      sha256 "552b606469036932ae0e08dd7c1281523c0f7443245de8b44f806bd79fb89baa"
    end

    on_intel do
      url "https://github.com/edudar/agburn/releases/download/v#{version}/agburn-#{version}-linux-x64.tar.gz"
      sha256 "743c534b5a4f132eebc9f95f0f2d5ea8fac8cab837183369d6872c22101d08cf"
    end
  end

  def install
    libexec.install "agburn", "ccusage"
    bin.install_symlink libexec/"agburn"
    doc.install "LICENSE", "README.md", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agburn --version")
    assert_match "Usage: agburn", shell_output("#{bin}/agburn --help")
  end
end
