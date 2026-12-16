#!/bin/bash
# Writes Formula/mobilenext.rb for the latest release of mobilenext-cli. Needs gh, logged in.
set -euo pipefail

repo=mobile-next/mobilenext-cli
cd "$(dirname "$0")"

release=$(gh api "repos/$repo/releases/latest")
tag=$(jq -r .tag_name <<<"$release")
version=${tag#v}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected tag: $tag" >&2; exit 1; }

# Prints the url and sha256 lines for one system. GitHub computes the digest of every asset.
asset() {
	local name="mobilenext-$version-$1.zip" digest
	digest=$(jq -r --arg name "$name" '.assets[] | select(.name == $name) | .digest // empty' <<<"$release")
	[[ $digest =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "no digest for $name" >&2; exit 1; }
	printf '      url "https://github.com/%s/releases/download/%s/%s"\n' "$repo" "$tag" "$name"
	printf '      sha256 "%s"' "${digest#sha256:}"
}
macos_arm=$(asset macos-arm64)
macos_intel=$(asset macos-amd64)
linux_arm=$(asset linux-arm64)
linux_intel=$(asset linux-amd64)

cat >Formula/mobilenext.rb <<RUBY
# Written by update.sh. Do not edit.
class Mobilenext < Formula
  desc "Command-line for the Mobile Next cloud"
  homepage "https://github.com/mobile-next/mobilenext-cli"
  version "$version"
  license "Apache-2.0"

  on_macos do
    on_arm do
$macos_arm
    end
    on_intel do
$macos_intel
    end
  end

  on_linux do
    on_arm do
$linux_arm
    end
    on_intel do
$linux_intel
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
RUBY
echo "$version"
