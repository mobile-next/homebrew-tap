# Written by update.sh. Do not edit.
class Mobilenext < Formula
  desc "Command-line for the Mobile Next cloud"
  homepage "https://github.com/mobile-next/mobilenext-cli"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v0.10.0/mobilenext-0.10.0-macos-arm64.zip"
      sha256 "d21dd2fa5648268248320e4894a6210efc0d2dcce52627e00e5d8e423185211e"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v0.10.0/mobilenext-0.10.0-macos-amd64.zip"
      sha256 "a4803d495bc2b7afa3e74f75ac6770eeedb50d1a994095bef828a9d05aa2a812"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v0.10.0/mobilenext-0.10.0-linux-arm64.zip"
      sha256 "0288d649e32aea81aa3805748c41631429f639617b327c2e86e431890227194b"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v0.10.0/mobilenext-0.10.0-linux-amd64.zip"
      sha256 "55f3f7a44d36bf7fa694fc116ff5cea1168fe8649403855d79f5642163192af9"
    end
  end

  def install
    bin.install "mobilenext"
    generate_completions_from_executable(bin/"mobilenext", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobilenext --version")
  end
end
