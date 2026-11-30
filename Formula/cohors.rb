class Cohors < Formula
  desc "Every git repo you own on one screen: terminal dashboard, CLI and MCP server"
  homepage "https://github.com/rushirb2001/cohors"
  version "0.9.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rushirb2001/cohors/releases/download/v0.9.11/cohors-aarch64-apple-darwin.tar.xz"
      sha256 "1a50141dac3dd5612cf974d9e372b3ecf938ca1b21105f1971cec12c41b1ec80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rushirb2001/cohors/releases/download/v0.9.11/cohors-x86_64-apple-darwin.tar.xz"
      sha256 "b9ffc9b4788b2dbf07559c3deaf12c4f9c421fc5ff112e424ddd0567c87dd39a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rushirb2001/cohors/releases/download/v0.9.11/cohors-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9d5030039966f198b1543d88cdefe8645c563cad3e003bb2bb1b7d163a5752fb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rushirb2001/cohors/releases/download/v0.9.11/cohors-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "17c8e543f54520c13622fee8be242763343e8e282dcf80e59b692e80366ebfe2"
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
      bin.install "cohors"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "cohors"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "cohors"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "cohors"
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
