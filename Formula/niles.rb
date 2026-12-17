class Niles < Formula
  desc "Coordinate coding agents from different model families in Herdr or tmux."
  homepage "https://github.com/Rhovian/niles"
  version "1.18.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Rhovian/niles/releases/download/v1.18.1/niles-aarch64-apple-darwin.tar.xz"
      sha256 "df35a021058181b2840293705c9f8805d828c6d6355e9a3c559cdffe65e147e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rhovian/niles/releases/download/v1.18.1/niles-x86_64-apple-darwin.tar.xz"
      sha256 "0a347b1da3ac2b6c540434214df653c969e1ba1cf9499a6a8048b58547571573"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Rhovian/niles/releases/download/v1.18.1/niles-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "10e6b9416e4dd91ea8c5977573c96713ee933f6ba9cb7e32213fba2a8eded326"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rhovian/niles/releases/download/v1.18.1/niles-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9f51fe7843a7d4043caeaaea7240cd6d78b76b0b7f0c9a5d86d498eabbdce266"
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
