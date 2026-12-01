# prune.zsh-theme
# Nord / Arctic Ice Studio 风格的树形方框 Zsh 主题

setopt PROMPT_SUBST

# ============================================================================
# Nord 配色定义 (支持 24-bit True Color 的终端)
# 若终端不支持 True Color，可替换为 256 色编号，如 240、244、110、167
# ============================================================================
local _c_line="%F{#434C5E}"      # 树形连接线颜色 (┌─╼ ╾─╼ └─╼)
local _c_bracket="%F{#616E88}"   # 方括号与提示符箭头颜色 ([ ] ▶)
local _c_text="%F{#88C0D0}"      # 主体文本颜色 (用户名、时间、路径、状态)
local _c_err="%F{#BF616A}"       # 非零退出码高亮颜色 (Nord Red)
local _c_root="%F{#EBCB8B}"      # root 用户高亮颜色 (Nord Yellow)
local _c_rst="%f"

# 用户名：root 用户显示黄色，普通用户显示冰蓝色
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
