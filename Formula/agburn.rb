class Agburn < Formula
  desc "Per-session cost and token usage for AI coding agents"
  homepage "https://agburn.edudar.dev"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.4.0/agburn-0.4.0-macos-arm64.tar.gz"
      sha256 "5f97e11d3ad125698669a0ab8ade78a5c962156b0204b0ec9e17bace7d898720"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.4.0/agburn-0.4.0-macos-x64.tar.gz"
      sha256 "db818839f0ead53103e33c2b0a37561e1e29ebc6edb4bed3cda86e096cd8dd4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.4.0/agburn-0.4.0-linux-arm64.tar.gz"
      sha256 "70b969b94b62dd8618f0c6d58a53d7904e1c8a4992b8d0baeb366bc68e828cac"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.4.0/agburn-0.4.0-linux-x64.tar.gz"
      sha256 "514d410794be635b130ff7e0f217fb72ddb2ca0ffdb2aa30deb761bcc969f179"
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
