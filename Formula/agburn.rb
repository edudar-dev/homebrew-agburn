class Agburn < Formula
  desc "Per-session cost and token usage for AI coding agents"
  homepage "https://agburn.edudar.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.3.0/agburn-0.3.0-macos-arm64.tar.gz"
      sha256 "0886922d2fe9024dbdb121b8f965fcaf3895b21c9cb5621fad182921742c5a48"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.3.0/agburn-0.3.0-macos-x64.tar.gz"
      sha256 "1694d99c048e8177cadc3fbadf44aaa3a0959a02dd430dd5b80daf21b63f075f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.3.0/agburn-0.3.0-linux-arm64.tar.gz"
      sha256 "f53163c556aab1dc91b60133fc8283cce54e08f83b33bb3441e5bf8a32775e86"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.3.0/agburn-0.3.0-linux-x64.tar.gz"
      sha256 "9cdcb15cef49230d1ece34672be202351865e94b9ea1ec187a7a53f189680413"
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
