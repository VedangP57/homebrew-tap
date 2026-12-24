class Gitty < Formula
  desc "A fast terminal git client with the GitHub Desktop experience"
  homepage "https://gitty.runs-on.dev"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/VedangP57/gitty/releases/download/v0.3.1/gitty-cli-aarch64-apple-darwin.tar.xz"
      sha256 "fbe2c20ee83b7321a3968ffed71d39106cab4f9eb81c9f999261ee6b5d6945a0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/VedangP57/gitty/releases/download/v0.3.1/gitty-cli-x86_64-apple-darwin.tar.xz"
      sha256 "218b1a542d2286f46edfbbf3a4ebc6150646416e87e8a1c3257f764271937493"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/VedangP57/gitty/releases/download/v0.3.1/gitty-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8dd1815510a777617a640a116457140145701aad3ae01e5db2e03d674280f8a1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/VedangP57/gitty/releases/download/v0.3.1/gitty-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b1be4aa69a764e68f5aee16147639fe03fd13190f43cc42428bf1115b830f42c"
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
