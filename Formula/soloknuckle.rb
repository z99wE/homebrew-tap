class Soloknuckle < Formula
  desc "Production hygiene CLI and local MCP server for AI-assisted development"
  homepage "https://github.com/z99wE/soloknuckle"
  url "https://registry.npmjs.org/soloknuckle/-/soloknuckle-1.3.6.tgz"
  sha256 "449370e3bf7099628d08de19f925a6324dd77981b1535e4d1cd671342986d29b"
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
