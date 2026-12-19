class WhatToRun < Formula
  desc "Task picker for the commands you can never remember in a repository"
  homepage "https://github.com/zanza00/what-to-run"
  version "0.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.2/what-to-run_0.10.2_darwin_arm64.tar.gz"
      sha256 "79ac7285707699bde19348c0471c7d144b82fa14832b16024983c599d49d0e13"
    end
    on_intel do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.2/what-to-run_0.10.2_darwin_amd64.tar.gz"
      sha256 "8d5640bc2262867c5ada097c9a6962c03d906ba6a042f4a89a6a6f49df8175df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.2/what-to-run_0.10.2_linux_arm64.tar.gz"
      sha256 "0a07c4fb60961aa5d4eec882d1fdafc223c14d42db7266bdb2ea1a4c4f773eea"
    end
    on_intel do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.2/what-to-run_0.10.2_linux_amd64.tar.gz"
      sha256 "671708b72ce2221a6b979236e1ea48de833efaa6be4ecc9fe55532029938877e"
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
