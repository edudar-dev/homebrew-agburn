class Agburn < Formula
  desc "Per-session cost and token usage for AI coding agents"
  homepage "https://agburn.edudar.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.2.0/agburn-0.2.0-macos-arm64.tar.gz"
      sha256 "72c1502611d1221e93aa9afd018b7695009d46bb5f5122867aef2ebef7b152cf"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.2.0/agburn-0.2.0-macos-x64.tar.gz"
      sha256 "7edc58eca355a5174e35f5d4efe6e82eaaf7d7b73ae7044b116ac1eb9be95a65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.2.0/agburn-0.2.0-linux-arm64.tar.gz"
      sha256 "bd82fc86e5458fea16528f0e289e97d1aeb411c7145f5336dde390a06e153e69"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.2.0/agburn-0.2.0-linux-x64.tar.gz"
      sha256 "7f7a16d4366cdc149cbae58e6edcfbcc8e0ed2cc9de79f5c788709e22b92d437"
    end
  end

  def install
    if OS.linux? && Hardware::CPU.arm?
      compatible_glibc = begin
        require "os/linux/glibc"
        ldd = Utils.popen_read("/usr/bin/ldd", "--version")
        ldd.match?(/\b(?:GNU libc|GLIBC)\b/i) &&          OS::Linux::Glibc.system_version >= Version.new("2.39")
      rescue StandardError
        false
      end
      odie "This binary requires system glibc 2.39 or later" unless compatible_glibc
    end
    if OS.linux? && Hardware::CPU.intel?
      compatible_glibc = begin
        require "os/linux/glibc"
        ldd = Utils.popen_read("/usr/bin/ldd", "--version")
        ldd.match?(/\b(?:GNU libc|GLIBC)\b/i) &&          OS::Linux::Glibc.system_version >= Version.new("2.39")
      rescue StandardError
        false
      end
      odie "This binary requires system glibc 2.39 or later" unless compatible_glibc
    end
    libexec.install "agburn", "ccusage"
    bin.install_symlink libexec/"agburn"
  end

  test do
    assert_match "Usage: agburn", shell_output("#{bin}/agburn --help")
  end
end
