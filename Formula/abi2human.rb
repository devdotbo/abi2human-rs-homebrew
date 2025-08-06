class Abi2human < Formula
  desc "Zero-dependency CLI tool to convert Ethereum ABI JSON to human-readable format"
  homepage "https://github.com/devdotbo/abi2human-rs"
  version "1.0.3"
  license "MIT OR Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devdotbo/abi2human-rs/releases/download/v#{version}/abi2human-macos-arm64"
      sha256 "PLACEHOLDER_SHA256_ARM64"
    else
      url "https://github.com/devdotbo/abi2human-rs/releases/download/v#{version}/abi2human-macos-amd64"
      sha256 "PLACEHOLDER_SHA256_AMD64"
    end
  end

  on_linux do
    url "https://github.com/devdotbo/abi2human-rs/releases/download/v#{version}/abi2human-linux-amd64"
    sha256 "PLACEHOLDER_SHA256_LINUX"
  end

  def install
    bin.install Dir["abi2human*"].first => "abi2human"
    chmod 0755, bin/"abi2human"
  end

  test do
    test_abi = <<~JSON
      [{
        "name": "transfer",
        "type": "function",
        "inputs": [
          {"name": "to", "type": "address"},
          {"name": "amount", "type": "uint256"}
        ],
        "outputs": [{"name": "", "type": "bool"}]
      }]
    JSON

    output = shell_output("echo '#{test_abi}' | #{bin}/abi2human")
    assert_match "function transfer(address to, uint256 amount) returns (bool)", output
  end
end