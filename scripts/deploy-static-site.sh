#!/usr/bin/env bash
# 静态站点一键部署（第 2 周 D13 的作业，这里是骨架，按 TODO 补全）
#
# 目标：幂等、可回滚、失败有明确报错
# 用法： sudo ./deploy-static-site.sh -s <源目录> -d <站点根目录> [-p <端口>]

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/log.sh
source "$SCRIPT_DIR/lib/log.sh"

SRC_DIR=""
WEB_ROOT="/srv/www/static"
PORT="80"

usage() {
    cat <<'EOF'
用法: sudo ./deploy-static-site.sh -s <源目录> -d <站点根目录> [-p <端口>]

  -s  要部署的静态文件目录（必填）
  -d  服务器上的站点根目录（默认 /srv/www/static）
  -p  监听端口（默认 80）
  -h  显示帮助
EOF
}

parse_args() {
    while getopts ":s:d:p:h" opt; do
        case "$opt" in
            s) SRC_DIR="$OPTARG" ;;
            d) WEB_ROOT="$OPTARG" ;;
            p) PORT="$OPTARG" ;;
            h) usage; exit 0 ;;
            :) die "参数 -$OPTARG 缺少取值" ;;
            \?) die "未知参数 -$OPTARG（用 -h 看帮助）" ;;
        esac
    done
    [[ -n "$SRC_DIR" ]] || { usage; die "缺少必填参数 -s"; }
    [[ -d "$SRC_DIR" ]] || die "源目录不存在: $SRC_DIR"
    [[ $EUID -eq 0 ]] || die "需要 root 权限，请用 sudo 执行"
}

# TODO 1: 检查并安装 nginx（已安装则跳过，输出"已安装"）
install_nginx() {
    :
}

# TODO 2: 把 $SRC_DIR 同步到 $WEB_ROOT
#         要求：先备份上一版到 $WEB_ROOT.bak.<时间戳>，失败可回滚
sync_files() {
    :
}

# TODO 3: 生成 nginx 站点配置到 /etc/nginx/sites-available/static
#         用 $WEB_ROOT 和 $PORT
write_nginx_conf() {
    :
}

# TODO 4: nginx -t 校验，通过才 reload；不通过要 rollback 并退出
reload_nginx() {
    :
}

# TODO 5: 收尾——输出访问地址（用 hostname -I 取第一个 IP）
summary() {
    :
}

main() {
    parse_args "$@"
    install_nginx
    sync_files
    write_nginx_conf
    reload_nginx
    summary
}

main "$@"
