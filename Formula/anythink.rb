class Anythink < Formula
  desc "CLI and MCP server for the Anythink backend-as-a-service platform"
  homepage "https://github.com/anythink-cloud/anythink-cli"
  version "0.2.41"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.41/anythink-osx-arm64"
      sha256 "f87abea57efae080ae3a40e5e7b562b1514f9cd0523f0f6c07712fa49d0df6a9"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.41/anythink-mcp-osx-arm64"
        sha256 "6b850c70d51d7ef4bedd72d61fd5a72a2eaa8d48c7f490450886b6ad4dceb1a6"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.41/anythink-osx-x64"
      sha256 "9dc3f5b892a4f4e265afc4fc21e192c726eb41e686820da784274042893deacd"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.41/anythink-mcp-osx-x64"
        sha256 "e1a965798d1797e63e04beacf626a45b26e8089a6e3581c6d3a3b9cfdb869c7e"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.41/anythink-linux-arm64"
      sha256 "7a8da36444721810a9de1b1f232811fbe55bdc97ec189ca7a7cdad4d2c02b9eb"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.41/anythink-mcp-linux-arm64"
        sha256 "eb112a56ceb29a418e9145d7eb940365ea25d2e0324c409314c544632ddf21e1"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.41/anythink-linux-x64"
      sha256 "a7e7e5072baffec0f7f4c454e7e2235ee0e3bf987785acf5f43a4e0f4b74d6ee"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.41/anythink-mcp-linux-x64"
        sha256 "910a83be1750f7d14c8d96565ffa9a36e72bd07749946fd04c1e7cf01f6ab2fd"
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
