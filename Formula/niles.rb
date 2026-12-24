class Niles < Formula
  desc "Coordinate coding agents from different model families in Herdr or tmux."
  homepage "https://github.com/Rhovian/niles"
  version "1.19.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Rhovian/niles/releases/download/v1.19.0/niles-aarch64-apple-darwin.tar.xz"
      sha256 "6e84b02536c445b2c079a8b01e9a3709aa989c7e7c013754129751cd8ebf7c01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rhovian/niles/releases/download/v1.19.0/niles-x86_64-apple-darwin.tar.xz"
      sha256 "f2064aaf7d16af70fe3914fda926567fd6d2cfd28d0ee36a6818936926aad49c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Rhovian/niles/releases/download/v1.19.0/niles-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "adf851539b91ebb6c97d565df090eb4393d1b8d974efb97e2b6afa04683b6267"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rhovian/niles/releases/download/v1.19.0/niles-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "92710f4ceb146a3d43845c96f8bebec4c1efbc70dd3226b5bd073f4effa49c40"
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
