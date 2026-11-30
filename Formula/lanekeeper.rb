class Lanekeeper < Formula
  desc "Keeps every AI coding agent in its lane: detects clashes between parallel agents"
  homepage "https://lanekeeper.dev"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.2/lk-darwin-arm64"
      sha256 "c903918531a1a1f60188f5a08b46e5cb41f08d5b90e262aa9094703b0b66f8f6"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.2/lk-darwin-x64"
      sha256 "7c3339d9b178027a99f28efce9ff4dbd5bc06a7d0a6f6e45109bc7a92fe7c2cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.2/lk-linux-arm64"
      sha256 "d9f7336ad8309a57a6e88bb1a74546c7f9baf49a2925f9399a8caeec8469e53c"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.2.2/lk-linux-x64"
      sha256 "268344bd57db315a241475645df660840f47b1a6189d7da253f2e7e49fcbb62d"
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
