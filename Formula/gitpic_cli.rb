class GitpicCli < Formula
  desc "Upload images to a GitHub repository and print Markdown links"
  homepage "https://github.com/tarnish233/gitpic"
  license "MIT"

  livecheck do
    url "https://github.com/tarnish233/gitpic/releases/latest"
    regex(%r{/tarnish233/gitpic/releases/tag/v(\d+\.\d+\.\d+)\z}i)
    strategy :header_match
  end

  on_macos do
    on_arm do
      url "https://github.com/tarnish233/gitpic/releases/download/v0.21.5/gitpic-aarch64-apple-darwin.tar.gz"
      sha256 "22a55f57187a097bf3fc1590f50bc26b21efeeb4c785d7c8c0e81716cc2da933"
    end
    on_intel do
      url "https://github.com/tarnish233/gitpic/releases/download/v0.21.5/gitpic-x86_64-apple-darwin.tar.gz"
      sha256 "32ac6d23e4582158c2dc11a1633042ce47b521eb7b49e91d48175dd4bf6f3a6a"
    end
  end

  on_linux do
    url "https://github.com/tarnish233/gitpic/releases/download/v0.21.5/gitpic-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "54582b589eed6fd4ab586ab26b1a6e7452d3ea66e5fdbb279174ace1a04244ce"

    depends_on arch: :x86_64
  end

  def install
    bin.install "gitpic"
    generate_completions_from_executable(bin/"gitpic", "completion")
  end

  test do
    assert_equal "gitpic #{version}", shell_output("#{bin}/gitpic --version").strip
  end
end
