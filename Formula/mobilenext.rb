# Written by update.sh. Do not edit.
class Mobilenext < Formula
  desc "Command-line for the Mobile Next cloud"
  homepage "https://github.com/mobile-next/mobilenext-cli"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.2.0/mobilenext-1.2.0-macos-arm64.zip"
      sha256 "11b7f6e8a4db0a3d1aab162a560418654ad8cbc4759549954aa214b2af78e41d"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.2.0/mobilenext-1.2.0-macos-amd64.zip"
      sha256 "4c834dc0cbdc68487404365f79014d25eee2c0120eebb23e2e70ebcc5584522c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.2.0/mobilenext-1.2.0-linux-arm64.zip"
      sha256 "e7e5a42fce402b79fef41fcb8458a8fdd33451cd10bc73a2c718034ffb951516"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.2.0/mobilenext-1.2.0-linux-amd64.zip"
      sha256 "a2ca0f14e0130889b56c719efe065f1e09fe2d1b07d70d972c11ac2f989d5ae2"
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
