# frozen_string_literal: true

class Bikeshedder < Formula
  desc "Native code review for GitHub and GitLab"
  homepage "https://bikeshedder.app"
  version "0.1.2"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/jsalvet/bikeshedder/releases/download/v0.1.2/bikeshedder-0.1.2-aarch64-apple-darwin.tar.gz"
    sha256 "54aed370503074988d3e88fb285a1c12d4307a9af63986506f548bbcb60f8031"
  end
  on_intel do
    url "https://github.com/jsalvet/bikeshedder/releases/download/v0.1.2/bikeshedder-0.1.2-x86_64-apple-darwin.tar.gz"
    sha256 "20bf9623d57d7506058a99c20b4f59692009a3bbb05cc7912410f9302568fe54"
  end

  depends_on :macos

  def install
    bin.install "bs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bs --version")
  end
end
