class Agburn < Formula
  desc "Per-session cost and token usage for AI coding agents"
  homepage "https://agburn.edudar.dev"
  version "0.6.0"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.6.0/agburn-0.6.0-macos-arm64.tar.gz"
      sha256 "89285aadaa4b26bafa1f84d351132524d644d1edd012a822d109a6a51bad2fea"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.6.0/agburn-0.6.0-macos-x64.tar.gz"
      sha256 "b248c6e7c1d285b8f2dcaf7ec4c95c1312b6fbb6a6b9aa573b0cc672d6165a4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.6.0/agburn-0.6.0-linux-arm64.tar.gz"
      sha256 "f5833bce6a5440ac6fefa84e51d0b0ed9928a691b19c63e1a147344ed6b3681f"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.6.0/agburn-0.6.0-linux-x64.tar.gz"
      sha256 "8f0df09da0cf346e64ee9182d630908f7ff43253b1a919d3ee6eb0c6ede51d7a"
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
