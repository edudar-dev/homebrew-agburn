class Agburn < Formula
  desc "Per-session cost and token usage for AI coding agents"
  homepage "https://agburn.edudar.dev"
  version "0.7.0"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.7.0/agburn-0.7.0-macos-arm64.tar.gz"
      sha256 "c8cabf3f773eb887f77a12e5dcc3120070d947db558ad0e4892d9ec794f506e5"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.7.0/agburn-0.7.0-macos-x64.tar.gz"
      sha256 "9d6852ce0eb70db99372b01198e4f61c1246f24c1ac1e4254187cc57697d8083"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.7.0/agburn-0.7.0-linux-arm64.tar.gz"
      sha256 "6c8660ea977599a224f6b02060a63386e9481f6cd4ad86e67e99601d227c1b3f"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.7.0/agburn-0.7.0-linux-x64.tar.gz"
      sha256 "539bea52504c1a36397dc5dd9c59c276c53c3484660471fb2a37ff8bd96c7e38"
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
