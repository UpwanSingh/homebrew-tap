class Lanekeeper < Formula
  desc "Keeps every AI coding agent in its lane: detects clashes between parallel agents"
  homepage "https://lanekeeper.dev"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.3.0/lk-darwin-arm64"
      sha256 "041cd378fcf2a814c990fc3b672e0c4f8d96d5d84f2021c92c40117c092d48c2"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.3.0/lk-darwin-x64"
      sha256 "feb7cfff4b4544a49e33eb6da5781cdfbe2c51dbf44a4693c5e006bf570e91c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.3.0/lk-linux-arm64"
      sha256 "abafcc8b7b5510f386a80b69011edb022e3619f9a758b567cb11dc919eca4921"
    end
    on_intel do
      url "https://github.com/UpwanSingh/lanekeeper/releases/download/v0.3.0/lk-linux-x64"
      sha256 "2a9208427c6eca32b6754002e0bddb926994da014534525ddd86042442840887"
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
