# homebrew-tap

个人 Homebrew tap，提供 paper2obs 与 GitPic CLI 的 Formula，以及 Skill Studio 的 macOS Cask。

## Skill Studio

集中管理 Claude Code、Codex 和项目的 skill。支持 macOS 12 Monterey 及以上，安装包同时支持 Apple Silicon 与 Intel。

```bash
brew tap tarnish233/tap
brew install --cask tarnish233/tap/skill-studio
```

通过本 Cask 安装、重装或升级时，会自动移除 Skill Studio.app 的 `com.apple.quarantine` 属性，避免因下载隔离标记而需要手动允许打开。使用 Homebrew 配置的应用目录（兼容 `--appdir`），不修改其他应用或系统 Gatekeeper 设置。当前安装包仍未经过 Apple 公证；直接下载 DMG 安装不包含这一步。

已通过旧版 Cask 安装且被拦截的用户，可执行 `brew update` 后再运行 `brew reinstall --cask tarnish233/tap/skill-studio`，应用新的安装步骤。

更新与卸载：

```bash
brew update
brew upgrade --cask tarnish233/tap/skill-studio
brew uninstall --cask tarnish233/tap/skill-studio
```

卸载仅移除应用，保留 `~/.skill-studio` 中的 Hub、配置及备份，以及各 Agent 和项目的 skill 文件。

[项目主页与使用说明](https://github.com/tarnish233/skill-studio) · [下载与更新日志](https://github.com/tarnish233/skill-studio/releases)

### 自动同步版本

Skill Studio 的 Release 工作流成功上传安装包后，会立即调用 `Update Homebrew tap` 工作流：检查最新正式版、下载 macOS 通用 DMG、核对 SHA-256，然后自动提交并推送本仓库的 Cask 更新。保留安装后移除隔离属性的步骤，无新版本时不产生提交。

触发点是发布成功，不是普通代码提交；草稿、预发布及旧版本不会覆盖当前 Cask。跨仓库推送使用仅对本 tap 有写权限的部署密钥，私钥保存在 Skill Studio 仓库的 `HOMEBREW_TAP_DEPLOY_KEY` Actions secret 中。

自动同步失败后，可以在 **Skill Studio 仓库** Actions → Update Homebrew tap → Run workflow 重试，或执行：

```bash
gh workflow run update-homebrew.yml --repo tarnish233/skill-studio
```

`brew livecheck --cask tarnish233/tap/skill-studio` 仍可用于手动检查版本。

## GitPic CLI

适合只需要 `gitpic` 命令的用户，例如在 Obsidian 中连接 GitPic。无需 GitPic.app、Rust 或 Cargo：

```bash
brew install tarnish233/tap/gitpic_cli
gitpic --version
```

如果 Homebrew 首次安装提示 formula 未受信任，确认 [公式内容](Formula/gitpic_cli.rb) 后执行 `brew trust --formula tarnish233/tap/gitpic_cli`，再重试安装。不需要信任整个 tap。如果已添加过 tap 但提示找不到 formula，先运行 `brew update`。

支持 macOS（Apple Silicon、Intel）和 Linux x86_64（发行包需要 glibc 2.39+）。Formula 使用 [GitPic 官方 Release](https://github.com/tarnish233/gitpic/releases) 的预编译包，Homebrew 核对对应的 SHA-256 后安装 `gitpic` 及 bash、zsh、fish 补全。

更新与卸载：

```bash
brew update
brew upgrade tarnish233/tap/gitpic_cli
brew uninstall tarnish233/tap/gitpic_cli # 如不再使用此 CLI；保留 GitPic 配置和历史
```

**GitPic.app 的旧 cask 没有恢复。** App 仍从官方发布页下载 DMG、在 App 内更新；已经在用 App 内置 CLI 的用户无需再装一份。如果安装了多份，可用 `command -v gitpic` 确认终端当前用的路径，或在 Obsidian 中明确选择所需的可执行文件。

维护：`brew livecheck tarnish233/tap/gitpic_cli` 可检查上游正式版本。发新版后，更新 `Formula/gitpic_cli.rb` 里三个资产的版本标签和各自的 SHA-256；未恢复旧的自动同步工作流。

## paper2obs

把 arXiv 论文或本地 PDF 转成 Obsidian 逐段左英右中的双语笔记。发布包自带 Python 与 PDF 依赖，不需要预装 Python 或 uv。

```bash
brew install tarnish233/tap/paper2obs
paper2obs --version
```

目前只提供 macOS Apple Silicon 发布包；Intel Mac 与 Linux 会在安装时被 Homebrew 明确拒绝。Formula 下载 [paper2obs 官方 Release](https://github.com/tarnish233/paper2obs/releases) 的预编译包，核对 SHA-256 后把整个 `app/` 目录装进 `libexec`，并在 `bin/paper2obs` 生成包装脚本，因此升级和卸载都由 Homebrew 管理。

随包的 Agent Skill 位于 `$(brew --prefix paper2obs)/libexec/skills/paper2obs/SKILL.md`；Obsidian 左右对照样式可用 `paper2obs css > paper2obs-columns.css` 导出。

如果 Homebrew 首次安装提示 formula 未受信任，确认 [公式内容](Formula/paper2obs.rb) 后执行 `brew trust --formula tarnish233/tap/paper2obs`，再重试安装。不需要信任整个 tap。

更新与卸载：

```bash
brew update
brew upgrade tarnish233/tap/paper2obs
brew uninstall tarnish233/tap/paper2obs
```

[项目主页与使用说明](https://github.com/tarnish233/paper2obs) · [下载与更新日志](https://github.com/tarnish233/paper2obs/releases)

### 自动同步版本

paper2obs 的 Release 发布成功后，会自动触发其仓库的 `Update Homebrew tap` 工作流：读取最新正式版、确认 `paper2obs-<版本>-macos-arm64.tar.gz` 已上传、下载并核对 SHA-256，然后提交并推送本仓库的 Formula 更新。草稿、预发布和旧版本不会覆盖当前 Formula。

跨仓库推送使用仅对本 tap 有写权限的部署密钥（`paper2obs release updater`），私钥保存在 paper2obs 仓库的 `HOMEBREW_TAP_DEPLOY_KEY` Actions secret 中。

自动同步失败后，可以在 **paper2obs 仓库** Actions → Update Homebrew tap → Run workflow 重试，或执行：

```bash
gh workflow run update-homebrew.yml --repo tarnish233/paper2obs
```

仍然可以手工更新 `Formula/paper2obs.rb` 里的版本标签和 SHA-256；`brew livecheck tarnish233/tap/paper2obs` 可检查上游正式版本。

## 已下架

**cloudot**（Cask，最后版本 0.6.1）—— 项目已停止开发，cask 于 2026-08 从这个 tap 移除。
已经装了的话按 [仓库 README](https://github.com/tarnish233/cloudot) 顶部的步骤退出
（**先 `cloudot unadopt` 再删 `~/.cloudot`**，反过来会留下悬空软链导致配置读不到），
然后 `brew uninstall --cask cloudot`。已发布的 DMG 仍在
[Releases](https://github.com/tarnish233/cloudot/releases) 里。
