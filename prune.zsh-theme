# prune.zsh-theme
# 随终端配色方案自动适配的树形方框 Zsh 主题

setopt PROMPT_SUBST

# ============================================================================
# 使用终端 ANSI 16 色（自动跟随终端主题变化）
# 8 (Bright Black) : 树形连接线、方括号、提示符箭头
# cyan             : 主体文本（用户名、退出码、任务数、时间、路径）
# red              : 非零退出码高亮
# yellow           : root 用户高亮
# ============================================================================
local _c_line="%F{8}"
local _c_bracket="%F{8}"
local _c_text="%F{cyan}"
local _c_err="%F{red}"
local _c_root="%F{yellow}"
local _c_rst="%f"

# 用户名：root 用户显示黄色，普通用户显示 cyan
local _user="%(!.${_c_root}.${_c_text})%n${_c_rst}"

# 上一条命令退出码：0 为正常颜色，非 0 为红色
local _exit_code="%(?.${_c_text}%?${_c_rst}.${_c_err}%?${_c_rst})"

# 后台任务数量 (%j)
local _jobs="${_c_text}%j${_c_rst}"

# 当前时间 (HH:MM:SS)
local _time="${_c_text}%*${_c_rst}"

# 当前工作目录 (~ 缩写形式)
local _cwd="${_c_text}%~${_c_rst}"

# 组装三行 Prompt
local _line1="${_c_line}┌─╼${_c_bracket}[${_user}${_c_bracket}]${_c_line}╾─╼${_c_bracket}[${_exit_code}${_c_bracket}][${_jobs}${_c_bracket}]${_c_line}╾─╼${_c_bracket}[${_time}${_c_bracket}]${_c_rst}"
local _line2="${_c_line}└─╼${_c_bracket}[${_cwd}${_c_bracket}]${_c_rst}"
local _line3="${_c_bracket}▶${_c_rst} "

PROMPT="${_line1}"$'\n'"${_line2}"$'\n'"${_line3}"
