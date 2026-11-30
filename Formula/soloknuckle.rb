class Soloknuckle < Formula
  desc "Production hygiene CLI and local MCP server for AI-assisted development"
  homepage "https://github.com/z99wE/soloknuckle"
  url "https://registry.npmjs.org/soloknuckle/-/soloknuckle-1.3.5.tgz"
  sha256 "4f6678c6991912a20212a2ac94783135a16c70d180edcb9f797a974a73aa4ed0"
  license "ISC"
  depends_on "node@20"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "soloknuckle", shell_output("#{bin}/soloknuckle --help")
  end
end
