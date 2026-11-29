class Lanekeeper < Formula
  desc "Keeps every AI coding agent in its lane: detects clashes between parallel agents"
  homepage "https://lanekeeper.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.0/lk-darwin-arm64"
      sha256 "6aebefc692265792c7a3f9cc2ce32ae317ab391b347d92b7db457a8e9430410b"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.0/lk-darwin-x64"
      sha256 "5fb58accef4e5389299f455538918fa6914b4457d33273b0ff5b074dbffcc5f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.0/lk-linux-arm64"
      sha256 "b15417067c2c31f8877690aebe8bc8b10a37c1dd3567b282587605b3d09bb8ae"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.0/lk-linux-x64"
      sha256 "c4d6de8bee13be368e7c5f6d839e6322e3e99799d5445cf2b5185c4265810dee"
    end
  end

  def install
    bin.install Dir["lk-*"].first => "lanekeeper"
    bin.install_symlink "lanekeeper" => "lk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lanekeeper --version")
  end
end
