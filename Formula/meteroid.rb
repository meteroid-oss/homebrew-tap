class Meteroid < Formula
  desc "The Meteroid API from the command line"
  homepage "https://github.com/meteroid-oss/meteroid-cli"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/meteroid-oss/meteroid-cli/releases/download/v0.1.0/meteroid-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d661a437b7096b1786bf15a2754d954bea68dd34846bd8c5be876e0cbf7f21fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/meteroid-oss/meteroid-cli/releases/download/v0.1.0/meteroid-cli-x86_64-apple-darwin.tar.xz"
      sha256 "e20b9123a23d19e6436225b94ba8212440a160d8ed1cd93e9f97d3de81cb5dc1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/meteroid-oss/meteroid-cli/releases/download/v0.1.0/meteroid-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "78da04ba0e64f82af2fe8eae252051787f7ef9d49b1a8cabd7e7f0acfd39c42a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/meteroid-oss/meteroid-cli/releases/download/v0.1.0/meteroid-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "94fdfe92ed1150007374451d395b8c3610010c7cec7c28e530df739404b8248b"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "meteroid"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "meteroid"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "meteroid"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "meteroid"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
