class Lanekeeper < Formula
  desc "Keeps every AI coding agent in its lane: detects clashes between parallel agents"
  homepage "https://lanekeeper.dev"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.1/lk-darwin-arm64"
      sha256 "8e61ef73d653eb0902e8d00e7be0ac8f777d5ed067be6966b3d6777e1ee98c92"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.1/lk-darwin-x64"
      sha256 "0d06174d4cc6bfe39dcbb8258ecfb08ae7445b697a526aed1f8001f691e45983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.1/lk-linux-arm64"
      sha256 "4aabc0dfb09d7c4eaf109464800d52b5697f6ad4e8cf1a948b91cadad9fddbce"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.1/lk-linux-x64"
      sha256 "f140a229195806d34b80d409b5627868491042b96d5b34c2fbbcd5c7fd77b192"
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
