# frozen_string_literal: true

class Bikeshedder < Formula
  desc "Native code review for GitHub and GitLab"
  homepage "https://bikeshedder.app"
  version "0.2.0"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/jsalvet/bikeshedder/releases/download/v0.2.0/bikeshedder-0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "780af6abf00cbf74cdf2fc7d925bdf97daed975dde0f584a3752ae97aa61db21"
  end
  on_intel do
    url "https://github.com/jsalvet/bikeshedder/releases/download/v0.2.0/bikeshedder-0.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "978bf51721cea80df9c4c423ce4eb74e1f450f5d1ac41b2f55f4face6df84340"
  end

  depends_on :macos

  def install
    bin.install "bs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bs --version")
  end
end
