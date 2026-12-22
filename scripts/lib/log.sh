#!/usr/bin/env bash
# 通用日志函数：给脚本统一输出格式
# 用法： source "$(dirname "$0")/lib/log.sh"

if [[ -t 1 ]]; then
    C_INFO=$'\033[36m'; C_WARN=$'\033[33m'; C_ERR=$'\033[31m'; C_OK=$'\033[32m'; C_OFF=$'\033[0m'
else
    C_INFO=""; C_WARN=""; C_ERR=""; C_OK=""; C_OFF=""
fi

_ts() { date '+%Y-%m-%d %H:%M:%S'; }

info()  { printf '%s %s[INFO]%s  %s\n' "$(_ts)" "$C_INFO" "$C_OFF" "$*"; }
ok()    { printf '%s %s[ OK ]%s  %s\n' "$(_ts)" "$C_OK"   "$C_OFF" "$*"; }
warn()  { printf '%s %s[WARN]%s  %s\n' "$(_ts)" "$C_WARN" "$C_OFF" "$*" >&2; }
error() { printf '%s %s[FAIL]%s  %s\n' "$(_ts)" "$C_ERR"  "$C_OFF" "$*" >&2; }

# 命令失败即退出，打印行号，方便定位
die() { error "$* (line ${BASH_LINENO[0]})"; exit 1; }

trap 'error "脚本异常退出，行号 $LINENO"' ERR
