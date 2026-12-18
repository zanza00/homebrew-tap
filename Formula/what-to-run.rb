class WhatToRun < Formula
  desc "Task picker for the commands you can never remember in a repository"
  homepage "https://github.com/zanza00/what-to-run"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.1/what-to-run_0.10.1_darwin_arm64.tar.gz"
      sha256 "d3b65137cbe82dd1d9ba8bf5fe1a69bba71d8eba4a9e57be08836bbf5350ba8c"
    end
    on_intel do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.1/what-to-run_0.10.1_darwin_amd64.tar.gz"
      sha256 "36f6918ddc0c01ff4261b44432fff8e2e0be63f0d3079fa9966dcb1792847aa5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.1/what-to-run_0.10.1_linux_arm64.tar.gz"
      sha256 "2aa022a20ec71df8d6ff2f8af205186f4094e880cf6a86e06f7ed829f2bf349e"
    end
    on_intel do
      url "https://github.com/zanza00/what-to-run/releases/download/v0.10.1/what-to-run_0.10.1_linux_amd64.tar.gz"
      sha256 "12289f7dc2aa11f7816e2faccec178ec9ed518d0d2a086d5c7300f36fd2b3fe6"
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
