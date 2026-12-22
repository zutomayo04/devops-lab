# 16 周计划 · 逐日拆解

写在前面的三条纪律：

1. **每周必须有一个"能演示的东西"**。没有产出的学习，四周后归零。
2. **卡住不超过 40 分钟**。超过就记到 `notes/blocked.md`，先跳过，周末集中解决。
3. **每天 5 分钟写笔记**。命令、报错原文、解决方式——这些就是面试素材。

---

## 第 0 步：环境准备（1–2 小时，本周末完成）

### 1. 装虚拟机

- VMware 新建虚拟机 → 自定义 → 客户机系统选 **Ubuntu 64 位**
- 内存 **4096 MB**，处理器 **4**，硬盘 **40 GB**（存为单文件，放 `D:\虚拟机\`）
- 网络：先试 **桥接**（能拿到和你同一网段的 IP，方便手机/SVN 验证）；拿不到改 **NAT** 并在 VMware 里加端口转发 `2222 → 22`、`8080 → 80`
- 安装时**不选**"安装 Ubuntu 桌面"，只装 **OpenSSH server**，其他附加包全部不选

如果手头只有 `ubuntu-24.04.3-desktop-amd64.iso`（桌面版），也能用，但装完系统更重。建议去清华镜像下 server 版：

```
https://mirrors.tuna.tsinghua.edu.cn/ubuntu-releases/24.04/
```

### 2. 装完进系统做四件事

```bash
# 1) 看 IP
ip -4 addr show

# 2) 装基础工具
sudo apt update && sudo apt install -y vim curl wget git htop net-tools tree unzip

# 3) 改主机名
sudo hostnamectl set-hostname lab01

# 4) 打第一个快照（VMware 菜单：虚拟机 → 快照 → 拍摄）
```

### 3. Windows 这边配 SSH

```powershell
# 生成密钥（一路回车）
ssh-keygen -t ed25519 -C "zhu@lab"

# 把公钥送到虚拟机（把 192.168.x.x 换成你的虚拟机 IP）
type $env:USERPROFILE\.ssh\id_ed25519.pub | ssh 用户名@192.168.x.x "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"

# 之后免密登录
ssh 用户名@192.168.x.x
```

**验收**：从 Windows 终端 `ssh` 直接进虚拟机，不用输密码。

---

## 第 1 周

### D1 · 文件系统与路径

**学**
- 目录树：`/etc` `/var` `/srv` `/opt` `/usr` `/home` 各放什么
- 绝对路径 vs 相对路径，`.` `..` `~` `-`
- `ls -lh` `cd` `pwd` `mkdir -p` `cp -r` `mv` `rm -rf`（**rm 前先 `ls` 一遍**）

**练**
```bash
# 建一个练习用的目录结构
mkdir -p ~/lab/{bin,conf,logs,data}
tree ~/lab

# 在 /srv 下建一个"网站目录"（后面要用）
sudo mkdir -p /srv/www/static
sudo chown -R $USER:$USER /srv/www

# 练习：用 find 找出系统里 7 天内改过的配置文件
sudo find /etc -type f -mtime -7 | head -20
```

**验收**：能说出 `/etc` 和 `/usr/local/etc` 的区别，`/var/log` 和 `/srv` 分别放什么。

---

### D2 · 权限、属主、链接

**学**
- `rwx` 对文件和目录含义**不同**（目录的 `x` 是"能进去"）
- 数字表示法 `644` `755` `600` `750`
- `chmod` `chown` `chgrp` `umask`
- 软链接 vs 硬链接

**练**
```bash
cd ~/lab
echo "hello" > data/a.txt

# 1) 造一个 750 的目录，验证别的用户进不去
mkdir -p data/secret && chmod 750 data/secret

# 2) 试试去掉目录的 x 位还能不能 cd 进去
chmod 640 data/secret && cd data/secret   # 会失败，理解为什么
chmod 750 data/secret

# 3) 软链接与硬链接的区别
ln -s a.txt data/soft_link
ln a.txt data/hard_link
ls -li data/     # 看 inode 号，硬链接同号
rm a.txt
cat data/hard_link   # 还能读
cat data/soft_link   # 断了

# 4) umask 验证：默认新文件是 644 还是 664？
umask
touch data/newfile && ls -l data/newfile
```

**验收**：能解释"为什么 `chmod 644` 的目录 `cd` 不进去"，以及软链接删掉源文件后会怎样。

---

### D3 · 文本处理三件套

这是运维最核心的手上功夫。**80% 的排障是在日志里找东西**。

**学**
- `grep -rn` `-i` `-A3 -B3` `-v` `--color`
- `sed -n '10,20p'` `s///g`
- `awk '{print $1, $NF}'` `-F` `NR` `$0`
- 管道与重定向 `|` `>` `>>` `2>&1` `tee`

**练**
```bash
# 造一份假日志
cat > ~/lab/logs/app.log <<'EOF'
2026-12-22 10:00:01 INFO  request /api/user 200 12ms
2026-12-22 10:00:02 WARN  slow query 1200ms
2026-12-22 10:00:03 ERROR connect redis timeout
2026-12-22 10:00:04 INFO  request /api/order 200 33ms
2026-12-22 10:00:05 ERROR upstream 502
EOF

# 1) 只看错误
grep ERROR ~/lab/logs/app.log

# 2) 统计每种级别出现次数
awk '{print $3}' ~/lab/logs/app.log | sort | uniq -c | sort -rn

# 3) 提取所有请求路径
grep request ~/lab/logs/app.log | awk '{print $5}'

# 4) 把所有 ERROR 改成大写 BUG
sed 's/ERROR/BUG/g' ~/lab/logs/app.log

# 5) 找出耗时 > 100ms 的行
awk '$NF+0 > 100' ~/lab/logs/app.log
```

**验收**：给一份 1000 行的 nginx access.log，能在 1 分钟内统计出访问量前 10 的 IP 和状态码分布。

---

### D4 · 进程与 systemd

**学**
- `ps aux` `pgrep -a` `top`/`htop`（看 %CPU、RES、状态列 S/R/D/Z）
- `kill -15` vs `kill -9`（先用 15，为什么）
- `nice`/`renice` 优先级
- systemd：`systemctl status/start/stop/enable`、`journalctl -u xxx -f --since`
- 写一个自己的 service 单元

**练**
```bash
# 1) 观察进程树
ps auxf | head -30

# 2) 造一个服务：用 python 起个静态服务器，被 systemd 托管
sudo tee /etc/systemd/system/labweb.service >/dev/null <<'EOF'
[Unit]
Description=Lab Static Web
After=network.target

[Service]
Type=simple
WorkingDirectory=/srv/www
ExecStart=/usr/bin/python3 -m http.server 8000
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable --now labweb
systemctl status labweb --no-pager
journalctl -u labweb -n 20 --no-pager

# 3) 验证自愈：杀掉进程，看它是否自动重启
sudo pkill -f "http.server 8000"
sleep 5 && systemctl status labweb --no-pager

# 4) 故意让它启动失败（改一个不存在的端口 99999），看报错长什么样
sudo sed -i 's/8000/99999/' /etc/systemd/system/labweb.service
sudo systemctl daemon-reload && sudo systemctl restart labweb
systemctl status labweb --no-pager
journalctl -u labweb -n 10 --no-pager
# 改回来
sudo sed -i 's/99999/8000/' /etc/systemd/system/labweb.service
sudo systemctl daemon-reload && sudo systemctl restart labweb
```

**验收**：能独立写出一个 systemd 服务，并解释 `Restart=always` 和 `Restart=on-failure` 的区别；能从 `journalctl` 里定位服务起不来的原因。

---

### D5 · 网络基础与抓包

**学**
- IP / 子网 / 网关 / DNS
- `ip addr` `ip route` `ss -lntp` `ss -tnp`
- `curl -v`（看 DNS → TCP → TLS → HTTP 全过程）
- `tcpdump -i any -nn port 8000`
- 理解"监听地址 `0.0.0.0` vs `127.0.0.1`"的区别

**练**
```bash
# 1) 看本机网络
ip -4 addr show
ip route

# 2) 看谁在监听
sudo ss -lntp

# 3) 用 curl 完整观察一次请求
curl -v http://127.0.0.1:8000/ 2>&1 | head -30

# 4) 抓包看 HTTP 明文
sudo timeout 10 tcpdump -i any -nn -A port 8000 &
curl -s http://127.0.0.1:8000/ > /dev/null
wait   # 看抓到的 GET 请求头

# 5) 验证 DNS
cat /etc/resolv.conf
getent hosts mirrors.tuna.tsinghua.edu.cn
dig +short mirrors.tuna.tsinghua.edu.cn
```

**验收**：能完整画出"浏览器访问 `http://192.168.x.x:8000` 时，从 DNS 到 TCP 到 HTTP 的每一步"，并能用 `ss` 证明服务确实在监听。

---

### D6 · 项目 1：把手上的静态站部署到虚拟机

把之前那个 `随机数字抽取器` 的 PWA 部署到 VM 的 nginx 上。**不许用图形界面，全程命令行。**

**步骤**
```bash
# 1) 装 nginx
sudo apt install -y nginx
sudo systemctl enable --now nginx

# 2) 传文件（在 Windows 侧执行）
scp -r C:\Users\22147\Documents\deepseek-harness\default-workspace\mobile-web\* 用户名@192.168.x.x:/srv/www/static/

# 3) 配站点
sudo tee /etc/nginx/sites-available/static >/dev/null <<'EOF'
server {
    listen 80;
    server_name _;
    root /srv/www/static;
    index index.html;

    access_log /var/log/nginx/static.access.log;
    error_log  /var/log/nginx/static.error.log;

    location / {
        try_files $uri $uri/ =404;
    }
}
EOF

sudo ln -sf /etc/nginx/sites-available/static /etc/nginx/sites-enabled/static
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl reload nginx

# 4) 验证
curl -I http://127.0.0.1/
curl -s http://127.0.0.1/ | head -5
```

**验收**：手机连同一网络，浏览器打开 `http://虚拟机IP/` 能看到页面。**这是你第一个可演示成果。**

---

### D7 · 复盘与提交

- 写 `notes/week01.md`：学了什么、卡在哪、怎么解的、命令速查
- 把这周的脚本放 `scripts/`，提交
```bash
git add -A && git commit -m "week01: Linux 基础 + nginx 部署静态站" && git push
```
- 打快照 `week01-done`

---

## 第 2 周

### D8 · 安全加固

- SSH：禁用密码登录（`PasswordAuthentication no`）、改端口、`PermitRootLogin no`
- `ufw`：只开 22 和 80
- `sudoers`：给普通用户限定命令（`visudo` 里写 `NOPASSWD: /usr/bin/systemctl restart nginx`）

**验收**：改完配置后没有把自己关在门外（改之前先开一个备用会话），并能证明 8080 端口从外部不可达。

### D9 · 磁盘与日志

- `df -h` `du -sh *` `lsblk` `find / -size +100M`
- 日志轮转 `/etc/logrotate.d/`，自己写一份对 nginx 日志的轮转配置
- 练习：造一个 2 GB 的大文件，然后用 `du`/`lsof` 找出是谁占着空间（模拟"删了文件但空间没释放"）

**验收**：能解释"`df` 显示满了但 `du` 加起来对不上"的三种原因。

### D10 · 性能排障演练

```bash
sudo apt install -y stress-ng sysstat
# 制造 CPU / 内存 / IO 压力，观察指标
stress-ng --cpu 4 --timeout 60s &
stress-ng --vm 2 --vm-bytes 1G --timeout 60s &

top; pidstat -u 1 5; iostat -x 1 3; free -h; vmstat 1 5
```

**验收**：给出"CPU 100% 时你的排查顺序"的完整答案（`top` → 找进程 → `pidstat`/`strace` → 看是用户态还是内核态 → 看线程）。

### D11 · 网络排障演练

- 故意用 `ufw` 挡住 80，用 `curl -v` 观察是"连接被拒"还是"超时"，两者含义不同
- 改坏 `/etc/resolv.conf`，观察域名解析失败的表现
- 模拟 502：停掉后端，让 nginx 反代到死端口

**验收**：看到 `502` / `504` / `Connection refused` / `Connection timeout` 四种现象，能各说出一种成因和排查第一步。

### D12 · Shell 脚本工程化

```bash
#!/usr/bin/env bash
set -euo pipefail          # 这三个是保命的
IFS=$'\n\t'
```

- 参数解析 `getopts`
- 函数 + 日志函数（`info`/`warn`/`error`，带时间戳和颜色）
- 幂等设计：重复执行不出错

**验收**：写一个 `install-nginx.sh`，跑两次结果一致，且第二次能识别"已安装"。

### D13 · 项目 2：一键部署脚本

把 D6 的手工步骤变成脚本 `scripts/deploy-static-site.sh`：

```
用法: ./deploy-static-site.sh -s <源目录> -d <目标目录> [-p 端口]
要求:
  1. 幂等，可重复执行
  2. 自动检测并安装 nginx
  3. 自动生成站点配置、校验、reload
  4. 失败时回滚（保留上一版备份）
  5. 输出成功提示和访问地址
```

**验收**：在干净快照上，一条命令完成部署；故意传错参数要有友好报错。

### D14 · 复盘与提交

- `notes/week02.md`
- 提交、打快照 `week02-done`
- 自测：不看笔记，能否从零部署一台 nginx 站点？不能就回去补

---

## 第 3–16 周：周目标与验收

### 第 3 周 · 反向代理与 HTTPS
- nginx 反代到后端服务、负载均衡（两个后端轮询）
- `certbot` 申请免费证书（用自签证书代替也行，重点是理解流程）
- **验收**：nginx 后面挂两个后端，停掉一个，请求不中断

### 第 4 周 · Docker 基础
- 镜像/容器/网络/卷/Dockerfile/多阶段构建
- 把第 2 周的应用容器化
- **验收**：镜像体积 < 200 MB，`docker compose up -d` 一条命令起全套

### 第 5 周 · Compose 与镜像治理
- nginx + app + redis 三服务编排，健康检查、依赖顺序
- 私有 registry（`registry:2`）推拉
- **验收**：能解释 `depends_on` 为什么不等于"准备好"，以及健康检查怎么写

### 第 6 周 · k3s 与 K8s 核心对象
- 单节点 k3s，Pod/Deployment/Service/Ingress/ConfigMap/Secret
- `kubectl describe`/`logs`/`get events` 排错三件套
- **验收**：能说出 Pod `Pending` / `ImagePullBackOff` / `CrashLoopBackOff` 各自的排查路径

### 第 7 周 · 业务上 K8s
- 把 compose 应用迁移，Ingress 暴露，PVC 挂数据
- 滚动更新与回滚（`kubectl rollout`）
- **验收**：改一次镜像版本，平滑更新；出错能一条命令回滚

### 第 8 周 · 监控告警
- Prometheus + node-exporter + Grafana，做一个业务面板（QPS/错误率/延迟/资源）
- 配一条告警规则并真的触发一次
- **验收**：能画架构图并解释指标从哪来、告警怎么到人

### 第 9 周 · 数据与缓存
- MySQL 安装、`mysqldump` 全量备份 + 恢复演练（记录耗时）
- Redis 持久化、内存淘汰策略
- **验收**：删库 → 恢复 → 数据一致，全程有记录

### 第 10 周 · Ansible
- inventory、playbook、roles、模板
- 用 playbook 在 2 台机器上装好 nginx + 应用
- **验收**：一条命令批量部署，重复执行不变更（幂等）

### 第 11 周 · CI/CD
- GitHub Actions：push → 构建镜像 → 推 registry → 部署
- 加一个"部署前跑测试"的 job
- **验收**：改一行代码 push，1 分钟后线上生效

### 第 12 周 · LLM 基础
- 调用 DeepSeek/通义/OpenAI 兼容接口，流式输出、重试、超时、成本估算
- 结构化输出（JSON）、Prompt 基本套路
- **验收**：写一个命令行小工具，输入问题返回结构化 JSON 结果

### 第 13 周 · RAG 最小闭环
- 文档切分 → embedding → 向量库（Chroma/Qdrant）→ 检索 → 拼上下文 → 回答
- 加"引用来源"
- **验收**：拿一份 PDF 手册做成问答，能答对 70% 以上，并给出出处

### 第 14 周 · Agent 工具调用（**作品 3**）
- Function Calling 原理，自己写 100 行 ReAct 循环（先别用框架）
- 工具集：查 Pod 状态、查日志、查监控指标
- **验收**：问"服务为什么 502"，Agent 能自己调用工具查到根因

### 第 15 周 · 简历与包装
- 三个项目写成 STAR，每个都要有数字
- README 补架构图、一键启动、截图
- **验收**：简历能在一页内讲清"你是谁 + 做过什么 + 会什么"

### 第 16 周 · 面试冲刺
- 20 道高频题过一遍（见路线图文档第四节）
- 找同学/我模拟面试 2 次
- **验收**：能连续讲 20 分钟自己的项目不卡壳
