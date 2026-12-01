class Lanekeeper < Formula
  desc "Keeps every AI coding agent in its lane: detects clashes between parallel agents"
  homepage "https://lanekeeper.dev"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.4.0/lk-darwin-arm64"
      sha256 "648e83362317c4e3f064962f33fd6d0f69fee41e74e5cc41a7be495f3c6e48d4"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.4.0/lk-darwin-x64"
      sha256 "14126cc0869e0ee98adc41a548fa0c5adb996f373ac4f9dab51e442148a08b72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.4.0/lk-linux-arm64"
      sha256 "b6c9e70126fd3f5aac6a4797f697fd7e759beb8f6e87b677e9a713be6f4f9c6f"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.4.0/lk-linux-x64"
      sha256 "2f5d43773aff9ca5bd8b0a9cc93301a8e1bd05b42af0578b9cfbb2f385c1e84b"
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
