class Anythink < Formula
  desc "CLI and MCP server for the Anythink backend-as-a-service platform"
  homepage "https://github.com/anythink-cloud/anythink-cli"
  version "0.2.39"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.39/anythink-osx-arm64"
      sha256 "4e88c234f7831542da4a9477a16ab0daba34cfc9d0f43dc34b677a6f2ab845d4"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.39/anythink-mcp-osx-arm64"
        sha256 "01167f51a9434070ad0c7e58ada61b8cc12dc652df25b23432407c8c38301c00"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.39/anythink-osx-x64"
      sha256 "b9af7d5bb2a703d92f71885bbf38efcdf5a46a556f47f69192902e9308b91dba"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.39/anythink-mcp-osx-x64"
        sha256 "a7d8b0d02ad1c3d6a57fb553875583aa25f1c035de5501439eadd5f1f90db2dc"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.39/anythink-linux-arm64"
      sha256 "b6ce4f4b73225980e21a198727f4f70cd529c2672d800741e87b52ef9f69b985"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.39/anythink-mcp-linux-arm64"
        sha256 "d4cd40dccf919a0b4418ab091c583dc711f67ffecdf9c8f72cca0c9326f933e3"
      end
    else
      url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.39/anythink-linux-x64"
      sha256 "56742206892b7cf089ac8fc1e559f8ce098eb01d9b865287c26a1394ca075c3e"

      resource "mcp" do
        url "https://github.com/anythink-cloud/anythink-cli/releases/download/v0.2.39/anythink-mcp-linux-x64"
        sha256 "c34b651bcec262c5127462236b9b0992980a2fb262c466f89d90581ef3594b60"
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
