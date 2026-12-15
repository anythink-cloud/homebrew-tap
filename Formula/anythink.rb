class Anythink < Formula
  desc "CLI and MCP server for the Anythink backend-as-a-service platform"
  homepage "https://github.com/anythink-cloud/anythink-cli"
  version "0.2.40"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.40/anythink-osx-arm64"
      sha256 "1f38e23fdbd872e42fc8c5fdf46338d39e9258d8c1e0a58b203137a17a03f926"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.40/anythink-mcp-osx-arm64"
        sha256 "274cae16579a88220f9c2f7a3b00bb3650c0cb7a39a660c241a5d179d0264d09"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.40/anythink-osx-x64"
      sha256 "51bf8851f8347144df536153c6ef4df9c15f2246a5f36d869ab5f1a812a38b5d"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.40/anythink-mcp-osx-x64"
        sha256 "03e335ada8492fd63a6319335f61d54fc726f0092a3041ce013814f471017abb"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.40/anythink-linux-arm64"
      sha256 "b19eae00800167af7ae294e9b5bb8b315d09ac9393d0e84da7a30b95848406e2"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.40/anythink-mcp-linux-arm64"
        sha256 "126653d42690a6dea5d0ecaef1f63ee4b82cac2e14cbf6508deaa93edb93d0ae"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.40/anythink-linux-x64"
      sha256 "f1528c06fbacb4133dbed4e2e8142971f0796ba959ffe8cebfdab7ad2d117517"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.40/anythink-mcp-linux-x64"
        sha256 "0f705b25de55aad0c754eef6898c55f1d93f60fa2bde5609e2e24ec3aa8dd000"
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
