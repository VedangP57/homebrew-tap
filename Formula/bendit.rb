class Bendit < Formula
  desc "Claude Code plugin that guards a project; run /bendit:adopt to set it up"
  homepage "https://github.com/VedangP57/bendit"
  url "https://github.com/VedangP57/bendit/archive/refs/tags/v0.5.4.tar.gz"
  sha256 "01de3b5e18442539298a1566c91a20b2df5d8b32cf1d5f0666641146ee41e9dd"
  license "MIT"

  def install
    bin.install "install.sh" => "bendit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bendit --version")
  end
end
