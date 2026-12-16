class Anythink < Formula
  desc "CLI and MCP server for the Anythink backend-as-a-service platform"
  homepage "https://github.com/anythink-cloud/anythink-cli"
  version "0.2.44"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.44/anythink-osx-arm64"
      sha256 "009d8d6c00874c3897b0e8369caa895cb3e12e1ab85a792ef2bf6c09cbd4b69a"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.44/anythink-mcp-osx-arm64"
        sha256 "0afa33a74be42089b98bec9f36aa43290f1de0696791f926702444fcfacba072"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.44/anythink-osx-x64"
      sha256 "9ee1fa1a54f5eb5321c5980d003875da0d6e635d7b4a117029ec3a5755689730"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.44/anythink-mcp-osx-x64"
        sha256 "758c7f0a5d3ca1a891bdd9c0289594593fc040c865b8d12c36ea075416b65ca4"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.44/anythink-linux-arm64"
      sha256 "8d44d7ae3cd1d1075836889dfa2b3b7193e24bd21c70775b3eba1c8c7961612b"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.44/anythink-mcp-linux-arm64"
        sha256 "47f6bb754a7931350c631cb743bf62cd0c0d48205214af02064ce20724a7d748"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.44/anythink-linux-x64"
      sha256 "77a9c5daac32ee17ef812423b1b194ffc4ceb1e39a11aea09c227a62e931a8be"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.44/anythink-mcp-linux-x64"
        sha256 "dc9deefd8b215ad8b6c8e20d8de6cc299f25215d2b272e738fe325a228ce323a"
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
