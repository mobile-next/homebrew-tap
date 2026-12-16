# Written by update.sh. Do not edit.
class Mobilenext < Formula
  desc "Command-line for the Mobile Next cloud"
  homepage "https://github.com/mobile-next/mobilenext-cli"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v0.9.0/mobilenext-0.9.0-macos-arm64.zip"
      sha256 "c4bc1365e687879976edb008e3cad1a4b23370d0864e7f725e79c3b099dbc613"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v0.9.0/mobilenext-0.9.0-macos-amd64.zip"
      sha256 "7e562ab64831e8ef8078554fb3d6bf7614be4c7a1e08db3ca5b81a979e01f9d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v0.9.0/mobilenext-0.9.0-linux-arm64.zip"
      sha256 "be9a8d5e8e36e564f7730b96fa7d6699cbcd6303309e82f5caaf0bba6e8ef2f6"
    end
    on_intel do
      url "https://github.com/mobile-next/mobilenext-cli/releases/download/v0.9.0/mobilenext-0.9.0-linux-amd64.zip"
      sha256 "32073ea683a3adbc733f0a56ebad880b8acf5f28ba13d47c02cb254dce64cd8a"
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
