# prune.zsh-theme
# 树形方框 Zsh 主题，取色自 momo（Open Color 色板）
#
# 终端当前是深色（Ghostty: catppuccin-mocha / Kitty: everforest-dark-medium），
# 所以默认用 momo 深色。终端换成浅色主题时，在 ~/.zshrc 里设置：
#   export PRUNE_LIGHT=1
#
# 支持 24-bit 真彩色（Ghostty、kitty、iTerm2 等）；不支持时退回 256 色近似。

setopt PROMPT_SUBST

# ============================================================================
# 调色板
#   momo dark : 连接线 #81858c / 文本 #74c0fc / 用户 #faa2c1
#               路径 #f9fafb / 错误 #ff8787 / root #ffd43b
#   momo light: 连接线 #979da6 / 文本 #1971c2 / 用户 #d6336c
#               路径 #0f1115 / 错误 #e03131 / root #e67700
# ============================================================================
if [[ ${COLORTERM:-} == (truecolor|24bit) ]]; then
  if [[ ${PRUNE_LIGHT:-0} == 1 ]]; then
    local _c_line="%F{#979da6}"
    local _c_text="%F{#1971c2}"
    local _c_user="%F{#d6336c}"
    local _c_path="%F{#0f1115}"
    local _c_err="%F{#e03131}"
    local _c_root="%F{#e67700}"
  else
    local _c_line="%F{#81858c}"
    local _c_text="%F{#74c0fc}"
    local _c_user="%F{#faa2c1}"
    local _c_path="%F{#f9fafb}"
    local _c_err="%F{#ff8787}"
    local _c_root="%F{#ffd43b}"
  fi
else
  # 256 色近似
  if [[ ${PRUNE_LIGHT:-0} == 1 ]]; then
    local _c_line="%F{245}"
    local _c_text="%F{32}"
    local _c_user="%F{161}"
    local _c_path="%F{234}"
    local _c_err="%F{160}"
    local _c_root="%F{130}"
  else
    local _c_line="%F{245}"
    local _c_text="%F{117}"
    local _c_user="%F{218}"
    local _c_path="%F{255}"
    local _c_err="%F{210}"
    local _c_root="%F{221}"
  fi
fi

local _c_bracket="${_c_line}"
local _c_rst="%f"

# 用户名：root 用户黄色，普通用户粉色
local _user="%(!.${_c_root}.${_c_user})%n${_c_rst}"

# 上一条命令退出码：0 为主体色，非 0 为红色
local _exit_code="%(?.${_c_text}%?${_c_rst}.${_c_err}%?${_c_rst})"

# 后台任务数量 (%j)
local _jobs="${_c_text}%j${_c_rst}"

# 当前时间 (HH:MM:SS)
local _time="${_c_text}%*${_c_rst}"

# 当前工作目录 (~ 缩写形式)
local _cwd="${_c_path}%~${_c_rst}"

# 组装三行 Prompt
local _line0=""
local _line1="${_c_line}┌─╼${_c_bracket}[${_user}${_c_bracket}]${_c_line}╾─╼${_c_bracket}[${_exit_code}${_c_bracket}][${_jobs}${_c_bracket}]${_c_line}╾─╼${_c_bracket}[${_time}${_c_bracket}]${_c_rst}"
local _line2="${_c_line}└─╼${_c_bracket}[${_cwd}${_c_bracket}]${_c_rst}"
local _line3="${_c_bracket}▶${_c_rst} "

PROMPT="${_line0}"$'\n'"${_line1}"$'\n'"${_line2}"$'\n'"${_line3}"
