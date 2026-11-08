class SsmCommander < Formula
  desc "Connect to EC2 instances and ECS containers by name through AWS Session Manager"
  homepage "https://github.com/rlaace423/ssm-commander"
  url "https://registry.npmjs.org/ssm-commander/-/ssm-commander-0.2.0.tgz"
  sha256 "3171617482c190c242dcaefde43423af008c03d7866e014656074cf6f26622a6"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def caveats
    <<~EOS
      ssm-commander needs AWS's Session Manager plugin, which Homebrew ships as a cask:
        brew install --cask session-manager-plugin
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ssm-commander --version")
  end
end
