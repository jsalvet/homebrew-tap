# frozen_string_literal: true

class Bikeshedder < Formula
  desc "Native code review for GitHub and GitLab"
  homepage "https://bikeshedder.app"
  version "0.1.0"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/jsalvet/bikeshedder/releases/download/v0.1.0/bikeshedder-0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "27816624438f5e3fdb39652ecf1892ce79ad0ff7294e277bd5dbbb7d3967ccff"
  end
  on_intel do
    url "https://github.com/jsalvet/bikeshedder/releases/download/v0.1.0/bikeshedder-0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "43c8a0c2e516680e9acf16b8a0e9788a8e4b6b3baf5e7e21946561ddfabb9148"
  end

  depends_on :macos

  def install
    bin.install "bs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bs --version")
  end
end
