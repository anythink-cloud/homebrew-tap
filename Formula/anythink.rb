class Anythink < Formula
  desc "CLI and MCP server for the Anythink backend-as-a-service platform"
  homepage "https://github.com/anythink-cloud/anythink-cli"
  version "0.2.43"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.43/anythink-osx-arm64"
      sha256 "e1750b83d8708376a91cab7dd32bc938692da510f94002d1d1393b82d2305802"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.43/anythink-mcp-osx-arm64"
        sha256 "521f5a473090000b89c5782b07f8bfbc25150affcb8ca83fe53d7fb90aeefea3"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.43/anythink-osx-x64"
      sha256 "649f1fade61a7f56ecaf3f96c3945338b46acb5d6f9f984e7fa2a77fcd59cf94"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.43/anythink-mcp-osx-x64"
        sha256 "158f707d9a10e0efa468a47f9b1ea33dda031c3dcecf5d3c5408baf282bca1a3"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.43/anythink-linux-arm64"
      sha256 "4bbb59bda13203972693412040e54e1407332253465990ec6618bd9e9175d4f9"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.43/anythink-mcp-linux-arm64"
        sha256 "2bd852370957171de97e25af83dd9352682ac94baa0f2c36ffbd20a87dc35cf0"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.43/anythink-linux-x64"
      sha256 "ce920ff5e9552f37d06ee58a8749ec882eca76c10b4c81a5488e4ad0760403c9"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.43/anythink-mcp-linux-x64"
        sha256 "20a560c0d0a9a9fa88cf0b24a5cf90a17a83ef2c603087dfc4671804038622ae"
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
