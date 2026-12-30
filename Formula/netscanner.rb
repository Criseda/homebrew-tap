# NetScanner's `ns` command-line LAN scanner, from its prebuilt release
# binaries. The macOS binaries come ad-hoc signed with the identifier
# io.github.criseda.netscanner: without that code identity, macOS hides
# the ARP table (MAC addresses, manufacturers, quiet hosts) from `ns`.
class Netscanner < Formula
  desc "Fast LAN scanner: host discovery, device identification and port scans"
  homepage "https://github.com/Criseda/NetScanner"
  license "GPL-3.0-only"

  # The macOS and Windows apps release from the same repository, as
  # macos-v... and windows-v..., so "latest" is not always this one.
  livecheck do
    url :homepage
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/Criseda/NetScanner/releases/download/v2.0.0/macos-arm64.zip"
      sha256 "1a76e809cae188ea994708a85087dba7be81309c5111531c4d1bb28f03dc7033"
    end
    on_intel do
      url "https://github.com/Criseda/NetScanner/releases/download/v2.0.0/macos-x86_64.zip"
      sha256 "22e43cb26ed7ee518d5a43427d296f70ef41bcbea2931485f9c4fc69c6a860a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Criseda/NetScanner/releases/download/v2.0.0/linux-arm64.zip"
      sha256 "90a363b672026206bb714a3f09ef4855cd02fc6da25385b6ac40d0996bed1b9f"
    end
    on_intel do
      url "https://github.com/Criseda/NetScanner/releases/download/v2.0.0/linux-x86_64.zip"
      sha256 "2fe6769a6e83dc9837c77a2b9d9eeee28adcb94632fb51665f2e054a290ea1dc"
    end
  end

  def install
    bin.install "ns"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/ns --version").strip
  end
end
