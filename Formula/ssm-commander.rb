class SsmCommander < Formula
  desc "Connect to EC2 instances and ECS containers by name through AWS Session Manager"
  homepage "https://github.com/rlaace423/ssm-commander"
  url "https://registry.npmjs.org/ssm-commander/-/ssm-commander-1.0.0.tgz"
  sha256 "58d163063ea3258864341b794ec5a47d867f6d36d8601c540c8e5c0d9f67a7d7"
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
