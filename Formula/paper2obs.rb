class Paper2obs < Formula
  desc "Turn arXiv papers and local PDFs into paragraph-aligned bilingual Obsidian notes"
  homepage "https://github.com/tarnish233/paper2obs"
  url "https://github.com/tarnish233/paper2obs/releases/download/v0.1.0/paper2obs-0.1.0-macos-arm64.tar.gz"
  sha256 "e0c70aeab280646cb71ff0e311c13b60f43e131205e74d337d18586bb1b2b2d9"
  license "AGPL-3.0-only"

  livecheck do
    url "https://github.com/tarnish233/paper2obs/releases/latest"
    regex(%r{/tarnish233/paper2obs/releases/tag/v(\d+\.\d+\.\d+)\z}i)
    strategy :header_match
  end

  depends_on arch: :arm64
  depends_on :macos

  def install
    # Homebrew 会剥离压缩包的唯一顶层目录，这里的工作目录就是发布包内容本身。
    # install.sh 仅用于免 Homebrew 的手动安装，Formula 接管后不再需要它。
    libexec.install "app", "skills", "paper2obs-columns.css", "README.md", "VERSION",
                    "LICENSE", "THIRD_PARTY_NOTICES.md", "THIRD_PARTY_LICENSES"

    # PyInstaller onedir 必须与 _internal 同目录运行，因此用包装脚本而不是符号链接。
    (bin/"paper2obs").write <<~SH
      #!/bin/sh
      exec "#{libexec}/app/paper2obs" "$@"
    SH
  end

  def caveats
    <<~EOS
      随包附带的 Agent Skill 位于：
        #{opt_libexec}/skills/paper2obs/SKILL.md

      Obsidian 左右对照样式可用以下命令导出：
        paper2obs css > paper2obs-columns.css
    EOS
  end

  test do
    assert_equal "paper2obs #{version}", shell_output("#{bin}/paper2obs --version").strip
    assert_match "paper2obs-columns", shell_output("#{bin}/paper2obs css")
  end
end
