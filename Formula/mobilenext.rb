# Written by update.sh. Do not edit.
class Mobilenext < Formula
  desc "Command-line for the Mobile Next cloud"
  homepage "https://github.com/mobile-next/mobilenext-cli"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.1.0/mobilenext-1.1.0-macos-arm64.zip"
      sha256 "d83a8590d04cb6dec10ccc570392762f7997982c0c317102a84ab9fdcf21d28c"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.1.0/mobilenext-1.1.0-macos-amd64.zip"
      sha256 "2b053720a3b10f346bc11bdc2fbba947457223b4ccbed25ed6de5dcc34f4e6c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.1.0/mobilenext-1.1.0-linux-arm64.zip"
      sha256 "8746bdfb847a984ab72095b73597c73422230558794cccd06b3bfc0804073639"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.1.0/mobilenext-1.1.0-linux-amd64.zip"
      sha256 "9a6027ecdbb9d3eaf5b7f4a80dde9f69a25f06af85a9d22fb030b508c4747927"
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
