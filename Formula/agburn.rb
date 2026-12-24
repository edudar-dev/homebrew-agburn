class Agburn < Formula
  desc "Per-session cost and token usage for AI coding agents"
  homepage "https://agburn.edudar.dev"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.5.0/agburn-0.5.0-macos-arm64.tar.gz"
      sha256 "21e864186d9954dd338b02c7212551ad27d51b7aa5939380ae2f0cef1d07764d"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.5.0/agburn-0.5.0-macos-x64.tar.gz"
      sha256 "d2a2f41ef84f18e105ecf66c591edda875f2455c830c5d0065f507a851b16c12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.5.0/agburn-0.5.0-linux-arm64.tar.gz"
      sha256 "e70be09f0c42129760bdacc16e5cac394339f49fe052a74315a3de882c1638cc"
    end
    on_intel do
      url "https://github.com/edudar-dev/agburn/releases/download/v0.5.0/agburn-0.5.0-linux-x64.tar.gz"
      sha256 "2c007eae239433ed450bc3d173ad5d8205fdde8f687b64ddc9479e21e65fb9c0"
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
