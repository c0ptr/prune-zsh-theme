# prune-zsh-theme

A three-line, tree-style Zsh prompt, colored with the **momo** palette
(Open Color).

```txt
┌─╼[prune]╾─╼[0][0]╾─╼[6:10:00]
└─╼[/]
▶
```

![prompt preview](preview.png)

## Colors

The prompt uses fixed colors (not the terminal's ANSI 16 palette), so it looks
the same in every terminal that supports them.

| Element | Dark (default) | Light |
| --- | --- | --- |
| tree lines, brackets, arrow | `#81858c` | `#979da6` |
| text (exit code 0, jobs, time) | `#74c0fc` | `#1971c2` |
| user | `#faa2c1` | `#d6336c` |
| path | `#f9fafb` | `#0f1115` |
| non-zero exit code | `#ff8787` | `#e03131` |
| root user | `#ffd43b` | `#e67700` |

- 24-bit color is used when `COLORTERM` is `truecolor` or `24bit`; otherwise the
  theme falls back to 256-color approximations.
- The dark palette is the default (made for dark terminals). For a light
  terminal, export `PRUNE_LIGHT=1` before starting the shell.

## Installation

### Oh My Zsh

Save `prune.zsh-theme` to **~/.oh-my-zsh/custom/themes/prune.zsh-theme**, then
set the following in `~/.zshrc`:

```bash
ZSH_THEME="prune"
```

Run `source ~/.zshrc` for the changes to take effect.

### Vanilla Zsh

Save `prune.zsh-theme` to `~/.zsh/prune.zsh-theme`, then add the following to the
end of `~/.zshrc`:

```bash
source ~/.zsh/prune.zsh-theme
```

Run `source ~/.zshrc` for the changes to take effect.

## 中文

三行树形 Zsh 提示符，配色取自 **momo**（Open Color）。

```txt
┌─╼[prune]╾─╼[0][0]╾─╼[6:10:00]
└─╼[/]
▶
```

### 配色

提示符使用固定色值（不再依赖终端的 ANSI 16 色），所以在支持真彩色的终端里
看起来一致。

| 元素 | 深色（默认） | 浅色 |
| --- | --- | --- |
| 连接线 / 方括号 / 箭头 | `#81858c` | `#979da6` |
| 主体文本（退出码 0、任务数、时间） | `#74c0fc` | `#1971c2` |
| 用户名 | `#faa2c1` | `#d6336c` |
| 路径 | `#f9fafb` | `#0f1115` |
| 非零退出码 | `#ff8787` | `#e03131` |
| root 用户 | `#ffd43b` | `#e67700` |

- 终端支持 24-bit 真彩色（`COLORTERM=truecolor` / `24bit`）时使用精确色值，
  否则退回 256 色近似值。
- 默认深色（适合深色终端）；浅色终端可 `export PRUNE_LIGHT=1`。

### 安装

**Oh My Zsh**：保存到 `~/.oh-my-zsh/custom/themes/prune.zsh-theme`，然后在
`~/.zshrc` 中设置：

```bash
ZSH_THEME="prune"
```

运行 `source ~/.zshrc` 生效。

**原生 Zsh**：保存到 `~/.zsh/prune.zsh-theme`，然后在 `~/.zshrc` 末尾添加：

```bash
source ~/.zsh/prune.zsh-theme
```

运行 `source ~/.zshrc` 生效。

## License

[MIT](LICENSE) © prune-zsh-theme contributors
