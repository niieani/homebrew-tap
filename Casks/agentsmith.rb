cask "agentsmith" do
  version "1.0.1"
  sha256 "faf92926e6a0b056b649976b8993882846edcdce720402ee41214ce998473452"

  url "https://github.com/niieani/agentsmith/releases/download/v#{version}/agentsmith_#{version}_darwin_arm64.tar.gz"
  name "agentsmith"
  desc "Assemble agent instructions and skills from reusable, scope-aware sources"
  homepage "https://github.com/niieani/agentsmith"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  binary "asmith"
end
