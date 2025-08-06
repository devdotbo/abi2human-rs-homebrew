class Abi2human < Formula
  desc "Zero-dependency CLI tool to convert Ethereum ABI JSON to human-readable format"
  homepage "https://github.com/devdotbo/abi2human-rs"
  version "1.0.3"
  license "MIT OR Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/devdotbo/abi2human-rs/releases/download/v#{version}/abi2human-macos-arm64"
      sha256 "8e3d7e929340bda0b4c2e5a03f7e33e8277fa0db8eda47bbe3a8cd0919bbd210"
    else
      url "https://github.com/devdotbo/abi2human-rs/releases/download/v#{version}/abi2human-macos-amd64"
      sha256 "ad8581a8a081d74b3dd253c3cc3876593e59346c4132f451e163ebe251f261bb"
    end
  end

  on_linux do
    url "https://github.com/devdotbo/abi2human-rs/releases/download/v#{version}/abi2human-linux-amd64"
    sha256 "e014ab04d5bd03a8545c66681aad0c8079e1e05747ef85e0d08213dc691885d3"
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