class WhatToRun < Formula
  desc "Task picker for the commands you can never remember in a repository"
  homepage "https://github.com/zanza00/what-to-run"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.0/what-to-run_0.10.0_darwin_arm64.tar.gz"
      sha256 "65d1a27ae7b5bf296cad010a05406ff461c9dbc52a8c67cbb46ca99db3b7aaf9"
    end
    on_intel do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.0/what-to-run_0.10.0_darwin_amd64.tar.gz"
      sha256 "ffd39cb04d5dc7ace7ffbbd138ecc51ae5570785a223ff15c864dfa9f421b334"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.0/what-to-run_0.10.0_linux_arm64.tar.gz"
      sha256 "be1db061a2b320165343254a26c06d778ffeadf9cfbaaf781b2151fd310e22f3"
    end
    on_intel do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.0/what-to-run_0.10.0_linux_amd64.tar.gz"
      sha256 "8456462ad124ae5b36ea57f833eb93de5f84749267a0a4d332586519b261f758"
    end
  end

  def install
    bin.install "wtr"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wtr --version").split.last
    assert_match "classic", shell_output("#{bin}/wtr --list-themes")
  end
end
