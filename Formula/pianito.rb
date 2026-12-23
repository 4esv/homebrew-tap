class Pianito < Formula
  desc "CLI piano tuner with guided coaching and real-time visual feedback"
  homepage "https://github.com/4esv/pianito"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/4esv/pianito/releases/download/v0.1.1/pianito-aarch64-apple-darwin.tar.xz"
      sha256 "7e3e2f70e2eb257a7ccf92b87894f305ce82e3379bd90c6f1d97a2dcbf97d82a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/4esv/pianito/releases/download/v0.1.1/pianito-x86_64-apple-darwin.tar.xz"
      sha256 "e15793e137b7d8623db7d77b48dfae2c6f429b8ea3cd8a8f41b83846c09bd080"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/4esv/pianito/releases/download/v0.1.1/pianito-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "d8e5bd9b3d0cdfd2c604b041b35a0273e0b61619cfdec967292b2afb44415268"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-unknown-linux-gnu": {},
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
      bin.install "pianito"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pianito"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pianito"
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
