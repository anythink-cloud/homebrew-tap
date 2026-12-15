class Anythink < Formula
  desc "CLI and MCP server for the Anythink backend-as-a-service platform"
  homepage "https://github.com/anythink-cloud/anythink-cli"
  version "0.2.42"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.42/anythink-osx-arm64"
      sha256 "6ca0c912bf054ab0391dcb70dd9cddbe5d4fb1a6dbacdbb59e1f8b7d7b2a19a4"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.42/anythink-mcp-osx-arm64"
        sha256 "e9b8450c5a942bb6773a875f85c9f3526be8892406b43f1bd087bcc3c83fe99b"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.42/anythink-osx-x64"
      sha256 "eb5c20f739ce99e12f9a8373cd41213edf5ff2ada080a567d7eb2c9cc32b7ad1"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.42/anythink-mcp-osx-x64"
        sha256 "726edb53154ce7c67c65db6a574fe514693e53e975c195cae4b6a2d1b5d23ba6"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.42/anythink-linux-arm64"
      sha256 "526bd9c1a211f6412adaf3ae5d0fd0333a20325ecd25c7d6b45b3e4350216cba"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.42/anythink-mcp-linux-arm64"
        sha256 "688552b4dc9024dbb04bcb2b00d4e70d2150fcabd94de4aee45887e3d4745ea2"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.42/anythink-linux-x64"
      sha256 "71faac33dcb7e38ec280208c81fe295ed2d99e027465a1353ecb5763cda10a76"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.42/anythink-mcp-linux-x64"
        sha256 "82e06625e817e185369c0801d8b29dc33ec6a5723411365f72e1bbe9613a1a54"
      end
    end
  end

  def install
    binary = Dir.glob("anythink-*").first || "anythink"
    mv binary, "anythink"
    chmod 0755, "anythink"
    bin.install "anythink"

    resource("mcp").stage do
      mcp_bin = Dir.glob("anythink-mcp-*").first || "anythink-mcp"
      mv mcp_bin, "anythink-mcp"
      chmod 0755, "anythink-mcp"
      bin.install "anythink-mcp"
    end
  end

  def caveats
    <<~EOS

       ░███                             ░██    ░██        ░██           ░██
      ░██░██                            ░██    ░██                      ░██
     ░██  ░██  ░████████  ░██    ░██ ░████████ ░████████  ░██░████████  ░██    ░██
    ░█████████ ░██    ░██ ░██    ░██    ░██    ░██    ░██ ░██░██    ░██ ░██   ░██
    ░██    ░██ ░██    ░██ ░██    ░██    ░██    ░██    ░██ ░██░██    ░██ ░███████
    ░██    ░██ ░██    ░██ ░██   ░███    ░██    ░██    ░██ ░██░██    ░██ ░██   ░██
    ░██    ░██ ░██    ░██  ░█████░██     ░████ ░██    ░██ ░██░██    ░██ ░██    ░██
                                 ░██
                           ░███████

    Whatever you're building, Anythink is the backend at your service.

    Get started:
      anythink login
      anythink --help

    MCP Server (for AI-powered development with Claude Code):
    Add the following to your .mcp.json:
      {
        "mcpServers": {
          "anythink": {
            "command": "anythink-mcp"
          }
        }
      }
    EOS
  end

  test do
    assert_match "anythink", shell_output("#{bin}/anythink --version")
  end
end
