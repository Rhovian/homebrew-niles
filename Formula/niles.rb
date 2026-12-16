class Niles < Formula
  desc "Coordinate coding agents from different model families in Herdr or tmux."
  homepage "https://github.com/Rhovian/niles"
  version "1.18.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Rhovian/niles/releases/download/v1.18.0/niles-aarch64-apple-darwin.tar.xz"
      sha256 "6a18fda6e7ca10401bfdb6e7bc6fc8d1af64d227a75ee376b53f1998e2497ae8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rhovian/niles/releases/download/v1.18.0/niles-x86_64-apple-darwin.tar.xz"
      sha256 "a62720decead7161cc48e8d0c824c1915d317bd5a917276f567f382a9010af85"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Rhovian/niles/releases/download/v1.18.0/niles-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f252bfddd50a25b6900910c1ba481687a43ec59269423bfb3c304c7be87808f1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rhovian/niles/releases/download/v1.18.0/niles-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f03919b88342ffe9c19c3c99e12633a5516a18120fbb74a2b2056761f9fc225a"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "niles"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "niles"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "niles"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "niles"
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
