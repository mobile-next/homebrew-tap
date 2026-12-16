# Written by update.sh. Do not edit.
class Mobilenext < Formula
  desc "Command-line for the Mobile Next cloud"
  homepage "https://github.com/mobile-next/mobilenext-cli"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.0.0/mobilenext-1.0.0-macos-arm64.zip"
      sha256 "ade8d579956e0d54ddd23f2d1aafb9586ec5b7c89c7e4afdde8154fdf90fbd1d"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.0.0/mobilenext-1.0.0-macos-amd64.zip"
      sha256 "6ecc9a8158c6b5bfc4e776f4ca68d7cd4b4dd3fd2a945971f66ebf7d90bf76f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.0.0/mobilenext-1.0.0-linux-arm64.zip"
      sha256 "80392e376d8ac0f03e7f5e48f838b48fcc388d63f6d0fa5359dffe326ef574f6"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v1.0.0/mobilenext-1.0.0-linux-amd64.zip"
      sha256 "10b7d821913d11faa967529378545508358ee6c8b5808b60972aa4cebe6cd544"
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
