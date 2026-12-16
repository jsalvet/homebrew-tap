# frozen_string_literal: true

class Bikeshedder < Formula
  desc "Native code review for GitHub and GitLab"
  homepage "https://bikeshedder.app"
  version "0.1.1"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/jsalvet/bikeshedder/releases/download/v0.1.1/bikeshedder-0.1.1-aarch64-apple-darwin.tar.gz"
    sha256 "7144b9285df73ddc79d127e11a36232e80df329e5c0b330358fe9b54e5e1d500"
  end
  on_intel do
    url "https://github.com/jsalvet/bikeshedder/releases/download/v0.1.1/bikeshedder-0.1.1-x86_64-apple-darwin.tar.gz"
    sha256 "e0c73251c00c0cdceaf6d930bcb8d8a046365ab37807cfbedde89117c8e79a10"
  end

  depends_on :macos

  def install
    bin.install "bs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bs --version")
  end
end
