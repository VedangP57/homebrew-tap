class Gitty < Formula
  desc "A fast terminal git client with the GitHub Desktop experience"
  homepage "https://gitty.runs-on.dev"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/VedangP57/gitty/releases/download/v0.3.0/gitty-cli-aarch64-apple-darwin.tar.xz"
      sha256 "260b1710bb4adf57b9328c4afa1d8746ec5ad28be3526704845723a191fc147a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/VedangP57/gitty/releases/download/v0.3.0/gitty-cli-x86_64-apple-darwin.tar.xz"
      sha256 "2c7c0ca2ba2766f14a6e5f1d3d9219d1bec4d07626c3e4db5e8d2a14ac3db726"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/VedangP57/gitty/releases/download/v0.3.0/gitty-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cb157f7981c058a1adfa2ce23ee341a8391c079ef71472cc1e9c1aba85a35a5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/VedangP57/gitty/releases/download/v0.3.0/gitty-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2f3b24b1679f184054680a045d6eb06f6b6a3722aab6fff1552c5c2cfe5316f6"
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
      bin.install "gitty"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gitty"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gitty"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gitty"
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
