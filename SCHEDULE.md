# 16 周整合日程（视频 + 任务）

> 这是把 [PLAN.md](PLAN.md) 的逐日任务和 [RESOURCES.md](RESOURCES.md) 的视频清单合并后的执行版
> 每周按"5 晚 + 1 全天 + 1 复盘"节奏，共 112 天
> 每晚 1.5 小时 = 看 40 分钟 + 动手 50 分钟；周六 4 小时项目；周日 2 小时复盘

## 怎么用这份表

1. 每天只看"今天这一行"，不要提前翻后面的
2. **看** 里的时间点指"看到哪个章节就停"，不用看完整个合集
3. **做** 必须当天完成，做完才能打勾
4. **交** 是当天必须留下的痕迹（文件 / 提交 / 笔记），没交等于没做
5. 卡超过 40 分钟 → 记 `notes/blocked.md` → 跳过

## 固定节奏

| 时间 | 内容 |
|---|---|
| 周一–周五 每晚 | 看 40 min → 关视频 → 动手 50 min |
| 周六 | 集中项目，卡点集中处理 |
| 周日 | 写周记 + 提交 + 打快照，2 小时 |

---

# 第 1 周 · Linux 基础

**本周目标**：能不看教程在命令行里完成文件、权限、进程、网络的基本操作
**周末产出**：一台能 SSH 登录的虚拟机 + nginx 跑起静态站

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W1D1 | 尚硅谷《3天搞定Linux》→ 目录结构、`ls/cd/mkdir/cp/mv/rm`、`find`（约 40 min） | 建 `~/lab/{bin,conf,logs,data}`；用 `find /etc -mtime -7` 找出近期改过的配置 | `notes/week01.md` 写下目录树各目录作用 |
| W1D2 | 同上 → 用户与权限、`chmod/chown/umask`、软硬链接 | 按 PLAN D2 全做一遍，重点验证"644 的目录 cd 不进去" | 截图或粘贴 `ls -li` 输出，说明 inode |
| W1D3 | 同上 → vim 基础、`grep/sed/awk`、管道重定向 | 造 5 行假日志，统计级别次数、提取路径、筛出 >100ms 的行 | 把 5 条命令写进 `notes/cheatsheet.md` |
| W1D4 | 麦兜搞IT《Linux Systemd完全入门》[BV1Tz4y1s7QW](https://www.bilibili.com/video/BV1Tz4y1s7QW)（24 min）+ 尚硅谷进程管理段（15 min） | 写 `/etc/systemd/system/labweb.service`，`enable --now`；`pkill` 验证自愈；故意改错端口看报错 | `systemctl status` 输出 + 能说出 `Restart=always/on-failure` 区别 |
| W1D5 | 尚硅谷 → 网络配置段（20 min）；于仕琪《13个基本命令》[BV1Uv4y127tU](https://www.bilibili.com/video/BV1Uv4y127tU)（25 min，1.25 倍速） | `ip addr`/`ip route`/`ss -lntp`；`curl -v` 看完整请求；`tcpdump -A port 8000` 抓包 | 画出"浏览器→VM:8000"的完整链路图（手画拍照也行） |
| W1D6 | 【GeekHour】30分钟Nginx入门 [BV1mz4y1n7PQ](https://www.bilibili.com/video/BV1mz4y1n7PQ)（24 min） | 装 nginx；`scp` 传 `mobile-web` 到 `/srv/www/static`；配 `/etc/nginx/sites-available/static`；`nginx -t` + reload | **手机浏览器打开 `http://虚拟机IP/` 能看到页面** |
| W1D7 | — | 写 `notes/week01.md`；提交；打快照 `week01-done` | 一次 commit + 一张快照 |

---

# 第 2 周 · Shell 工程化 + 系统加固

**本周目标**：把手工步骤写成可重复执行的脚本
**周末产出**：`deploy-static-site.sh` 填完全部 TODO，一条命令部署

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W2D1 | 尚硅谷《Shell脚本从入门到实战》[BV1hW41167NW](https://www.bilibili.com/video/BV1hW41167NW) → 变量、引号、条件判断（前 40 min） | 配 SSH 密钥免密；`PasswordAuthentication no`；`ufw` 只开 22/80；验证 8080 不可达 | `ss -lntp` + `ufw status` 输出 |
| W2D2 | 同上 → 循环、`test`、`[[ ]]`（40 min） | `df -h` / `du -sh *` / `lsof` 练习；造 2 GB 文件后删除但保持 fd 打开，观察 `df` 与 `du` 不一致 | 解释"df 满了但 du 对不上"的 3 种原因 |
| W2D3 | 同上 → 函数、数组、`case`（40 min） | `apt install stress-ng sysstat`；制造 CPU/内存/IO 压力，用 `top`/`pidstat`/`iostat`/`vmstat` 观察 | 写出"CPU 100% 排查顺序"6 步 |
| W2D4 | 同上 → 正则与文本处理（30 min） | 用 `ufw` 挡 80 端口，`curl -v` 观察"拒绝"vs"超时"；停后端制造 502/504 | 四种现象（502/504/refused/timeout）各写一个成因 |
| W2D5 | 同上 → `set -euo pipefail`、`getopts`、trap（最后 30 min） | 写 `install-nginx.sh`，跑两次验证幂等 | 第二次执行的输出要显示"已安装，跳过" |
| W2D6 | 回看 systemd 那 24 min（已看过，跳着看） | 填 `scripts/deploy-static-site.sh` 的 5 个 TODO：检测安装、备份同步、生成配置、校验回滚、输出地址 | **在干净快照上：一条命令完成部署** |
| W2D7 | — | 自测：不看笔记能否从零部署？写 `notes/week02.md`；提交；快照 `week02-done` | 一次 commit + 一张快照 |

---

# 第 3 周 · Nginx 深入

**本周目标**：反向代理、负载均衡、HTTPS、日志分析
**周末产出**：一套"静态站 + 反代 + 双后端 + HTTPS"的组合

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W3D1 | 尚硅谷《Nginx由浅入深》[BV1zJ411w7SV](https://www.bilibili.com/video/BV1zJ411w7SV) → 反向代理章节（40 min） | 起一个 8000 端口的 Python 服务，nginx 反代到它 | `curl -I http://IP/` 返回 200，且 access.log 有记录 |
| W3D2 | 同上 → 负载均衡章节（40 min） | 起两个后端（8000/8001，返回不同内容），配置 upstream 轮询 | 连续 curl 10 次，两个后端都出现 |
| W3D3 | 同上 → HTTPS/证书章节（40 min） | `openssl` 自签证书，配 443，配 HTTP→HTTPS 跳转 | `curl -k https://IP/` 成功 |
| W3D4 | 尚硅谷 → 日志与缓存章节（40 min） | 自定义 `log_format` 加 `$upstream_response_time`；用 awk 统计耗时 TOP10 | 一条 awk 命令的成品，存进 cheatsheet |
| W3D5 | 尚硅谷 → 限流/安全章节（40 min） | `limit_req` 限流 10r/s，用 `ab` 或 `wrk` 压测验证 503 | 压测前后的状态码分布 |
| W3D6 | CodeSheep《前后端分离项目部署含nginx》[BV1uK411p7Bp](https://www.bilibili.com/video/BV1uK411p7Bp)（39:53） | 整合成一个 nginx：`/` 静态、`/api` 反代、双后端负载、443 全站 | 架构图 + 一份可复用的 nginx.conf |
| W3D7 | — | 复盘，提交，快照 `week03-done` | commit + 快照 |

---

# 第 4 周 · Docker 基础

**本周目标**：容器化一切，镜像要小
**周末产出**：静态站 + FastAPI 服务都跑在容器里

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W4D1 | 【GeekHour】30分钟Docker入门 [BV14s4y1i7Vf](https://www.bilibili.com/video/BV14s4y1i7Vf)（26 min） | 装 docker（官方脚本）；`hello-world`；`run -it ubuntu bash`；`ps`/`images`/`logs`/`inspect` | `docker version` + 能说出镜像与容器区别 |
| W4D2 | 尚硅谷《Docker教程3小时速通》[BV1Zn4y1X7AZ](https://www.bilibili.com/video/BV1Zn4y1X7AZ) → 镜像与容器操作（40 min） | 手写第一个 Dockerfile（python:3.12-slim + 静态站） | 镜像能跑起来，`curl` 通 |
| W4D3 | 同上 → 数据卷与网络（40 min） | 用 `-v` 挂载配置；建自定义 bridge 网络，两容器互 ping | `docker network inspect` 输出 |
| W4D4 | 同上 → 多阶段构建（40 min） | 把镜像从 1 GB+ 压到 200 MB 以内（多阶段 + slim + 清理缓存） | **压前/压后体积对比截图** |
| W4D5 | 同上 → 镜像仓库（30 min） | 起 `registry:2`，打 tag 推送拉取；理解 tag 策略 | 私有仓库里的镜像列表 |
| W4D6 | 技术爬爬虾《40分钟Docker实战攻略》[BV1THKyzBER6](https://www.bilibili.com/video/BV1THKyzBER6)（39:28，查漏用） | 把第 3 周的 nginx 配置整体容器化，替换掉宿主机 nginx | 停掉宿主机 nginx 后站点仍正常 |
| W4D7 | — | 复盘，提交，快照 `week04-done` | commit + 快照 |

---

# 第 5 周 · Docker Compose

**本周目标**：一条命令起整套服务
**周末产出**：nginx + app + redis 的 compose 编排

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W5D1 | 尚硅谷 → Compose 章节（40 min） | 写第一个 `docker-compose.yml`（单服务），`up -d`/`down`/`logs` | 能说出 `up` 和 `run` 的区别 |
| W5D2 | 同上（40 min） | 三服务编排：nginx + app + redis，用服务名互相访问 | `docker compose ps` 全 Up |
| W5D3 | 同上 → 健康检查（40 min） | 给 app 加 `healthcheck`；nginx 加 `depends_on: condition: service_healthy` | 故意让 app 启动慢，证明 nginx 会等 |
| W5D4 | 同上 → 环境变量与 secrets（40 min） | 用 `.env` 管理配置；把密码放进 `secrets` 而非明文 | 说清 `depends_on` 为什么不等于"准备好了" |
| W5D5 | 同上 → 卷与备份（30 min） | 数据卷持久化 redis；验证 `down` 后数据还在 | 重启前后 `redis-cli GET` 一致 |
| W5D6 | 回看 W4 的多阶段构建 | 写 `Makefile` 或封装脚本：`make up/down/logs/rebuild`；整套部署时间记录 | **一条命令 60 秒内起全套** |
| W5D7 | — | 复盘，提交，快照 `week05-done` | commit + 快照 |

---

# 第 6 周 · Kubernetes 入门（k3s）

**本周目标**：把 compose 的东西搬到 k3s 上
**周末产出**：静态站在 k3s 里通过 Ingress 访问

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W6D1 | 小白debug《k8s是什么》[BV1Du4m137pK](https://www.bilibili.com/video/BV1Du4m137pK)（6:30）+ GeekHour《Kubernetes一小时》[BV1Se411r7vY](https://www.bilibili.com/video/BV1Se411r7vY)（61 min） | 只做笔记，不装。写下 Pod/Deployment/Service/Ingress 各管什么 | 一张手画的架构图 |
| W6D2 | 尚硅谷《K8s入门到实战》[BV1GT4y1A756](https://www.bilibili.com/video/BV1GT4y1A756) → 安装与 kubectl（40 min） | 装 k3s（`curl -sfL https://get.k3s.io | sh -`）；`kubectl get nodes`；配 `KUBECONFIG` | 节点 Ready |
| W6D3 | 同上 → Pod 与 Deployment（40 min） | 手写 Deployment yaml，`scale` 到 3，`kubectl get pods -o wide` | 3 个 Pod 分布正常 |
| W6D4 | 同上 → Service 与 Ingress（40 min） | ClusterIP/NodePort 各建一个；装 traefik（k3s 自带）配 Ingress | 域名/IP 能访问 |
| W6D5 | 同上 → ConfigMap/Secret/Volume（40 min） | 把 nginx 配置做成 ConfigMap 挂载；密码做 Secret | `kubectl describe` 能看到挂载 |
| W6D6 | 回看 GeekHour 后半段 | 把第 5 周的 compose 应用整体迁移到 k3s（Deployment + Service + Ingress） | `kubectl get all` 全绿，页面可访问 |
| W6D7 | — | 复盘，提交，快照 `week06-done` | commit + 快照 |

---

# 第 7 周 · Kubernetes 进阶与排错

**本周目标**：会更新、会回滚、会排错
**周末产出**：三种典型故障都能 5 分钟内定位

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W7D1 | 尚硅谷 → 滚动更新章节（40 min） | `kubectl set image` 更新版本，`kubectl rollout status/history/undo` | 平滑更新 + 一条命令回滚 |
| W7D2 | 同上 → 探针章节（40 min） | 配 `livenessProbe`/`readinessProbe`；故意配错让 Pod 反复重启 | 说清两种探针的区别 |
| W7D3 | 同上 → 资源限制（40 min） | 配 `requests`/`limits`；把 limit 设很小触发 OOMKilled | `kubectl describe` 里的 OOMKilled 现场 |
| W7D4 | 同上 → 排错（40 min） | **制造三种故障**：`ImagePullBackOff`（写错镜像名）、`CrashLoopBackOff`（启动即退出）、`Pending`（要求 100 核 CPU）；分别用 describe/logs/events 定位 | 三条排错记录写进 `notes/blocked.md` |
| W7D5 | 尚硅谷 → Helm 章节（40 min） | 装 helm；`helm install` 一个 nginx chart；`helm upgrade --set` | 会改 values 就够 |
| W7D6 | — | 把第 6 周的项目改用 Helm 打包；写 `values.yaml` 区分 dev/prod | 一条 `helm upgrade --install` 完成部署 |
| W7D7 | — | 复盘，提交，快照 `week07-done` | commit + 快照 |

---

# 第 8 周 · 监控告警

**本周目标**：出事之前能知道，出事之后能定位
**周末产出**：一个真能触发告警的面板

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W8D1 | 程序员鱼皮《Prometheus+Grafana 保姆级》[BV1QPYDztEtW](https://www.bilibili.com/video/BV1QPYDztEtW)（38 min） | 只记架构：exporter → prometheus → grafana → alertmanager | 画出指标流向图 |
| W8D2 | 尚硅谷《Prometheus+Grafana+睿象云》[BV1HT4y1Z7vR](https://www.bilibili.com/video/BV1HT4y1Z7vR) → 部署（40 min） | 部署 prometheus + node-exporter；`up` 指标能看到目标 | targets 全 UP |
| W8D3 | 同上 → PromQL（40 min） | 写 5 条查询：CPU 使用率、内存使用率、磁盘可用、网络流量、请求 QPS | 5 条 PromQL 存进 cheatsheet |
| W8D4 | 同上 → Grafana（40 min） | 导入 Node Exporter 面板；自己再建一个业务面板（QPS/错误率/延迟） | 两张面板截图 |
| W8D5 | 同上 → 告警（40 min） | 写告警规则：错误率 > 5% 持续 2 分钟；Alertmanager 配邮件或 webhook | 故意触发一次，收到通知 |
| W8D6 | 同上 → 生产实践部分 | 把第 7 周的应用接进监控；配一条"Pod 重启次数 > 3"告警 | 完整监控告警链路跑通 |
| W8D7 | — | 复盘，提交，快照 `week08-done` | commit + 快照 |

---

# 第 9 周 · 数据与缓存

**本周目标**：会备份、会恢复、知道 Redis 怎么坏的
**周末产出**：一个自动备份脚本 + 一次完整的删库恢复演练

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W9D1 | 文档为主：`dev.mysql.com` 备份章节；视频只搜"MySQL 主从复制"补概念（30 min） | 装 MySQL 8；建库建表插 10 万行测试数据 | 库能连上 |
| W9D2 | — | `mysqldump` 全量备份；记录耗时和文件大小 | 备份文件 + 耗时数字 |
| W9D3 | — | **删库 → 恢复 → 校验行数一致**；全程计时 | 恢复耗时（这个数字面试要用） |
| W9D4 | 搜"Redis 持久化 RDB AOF"（30 min） | 装 Redis；配 RDB + AOF；`kill -9` 后验证数据还在 | 重启前后数据一致 |
| W9D5 | 搜"Redis 内存淘汰策略"（30 min） | 设 `maxmemory` + 策略；灌数据触发淘汰；观察 key 消失 | 能说出 6 种策略区别 |
| W9D6 | — | 写 `backup-mysql.sh`（带日期、压缩、保留 7 天）；`cron` 每天 3 点执行 | 脚本 + crontab + 一次成功执行日志 |
| W9D7 | — | 复盘，提交，快照 `week09-done` | commit + 快照 |

---

# 第 10 周 · Ansible

**本周目标**：从"一台台弄"变成"批量弄"
**周末产出**：一条命令搞定两台机器的完整部署

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W10D1 | 智汇云校《2025版 Ansible 自动化运维》[BV1iBG1zMEK2](https://www.bilibili.com/video/BV1iBG1zMEK2)（前 40 min） | 克隆一台 VM（lab02）；配 SSH 免密；写 inventory | `ansible all -m ping` 全绿 |
| W10D2 | 同上（40 min） | ad-hoc 练习：`-m apt`、`-m copy`、`-m service`、`-m shell` | 5 条 ad-hoc 命令存 cheatsheet |
| W10D3 | 同上 → playbook（40 min） | 写第一个 playbook：装 nginx + 启动 + 放静态页 | 跑通，`curl` 两台都能访问 |
| W10D4 | 同上 → roles 与模板（40 min） | 拆成 role；用 `template` 模块生成带变量的 nginx 配置 | 改 inventory 变量，配置自动变 |
| W10D5 | 同上 → vault（30 min） | `ansible-vault` 加密密码文件；playbook 里引用 | 明文密码不出现在仓库 |
| W10D6 | 老男孩《Ansible 45 节课》[BV1DY4y137Be](https://www.bilibili.com/video/BV1DY4y137Be) 挑着查漏 | 整合：`site.yml` 一键部署 nginx + app + 监控到两台机 | **一条命令两台机全部就绪** |
| W10D7 | — | 复盘，提交，快照 `week10-done` | commit + 快照 |

---

# 第 11 周 · CI/CD

**本周目标**：改代码 push 之后自动上线
**周末产出**：端到端流水线，1 分钟上线

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W11D1 | 技术蛋老师《GitHub Actions 入门核心》[BV1aT421y7Ar](https://www.bilibili.com/video/BV1aT421y7Ar)（15:51）+ Hucci《为什么用 Actions 做 CICD》[BV1jNSEBiE6D](https://www.bilibili.com/video/BV1jNSEBiE6D)（10:02） | 建 `.github/workflows/ci.yml`，先跑 `echo hello` | Actions 页面绿色勾 |
| W11D2 | `docs.github.com/actions` 的 workflow 语法（40 min） | 加 job：checkout + 装依赖 + 跑 lint/测试 | 测试 job 能跑 |
| W11D3 | 同上 → secrets 与缓存（40 min） | 配 `secrets.DOCKER_TOKEN`；加依赖缓存加速 | 构建时间对比 |
| W11D4 | 同上 → 构建与推送（40 min） | 加 job：`docker build` + 推 GHCR | 镜像出现在 Packages |
| W11D5 | 同上 → 部署（40 min） | 加 job：SSH 到 VM 或 `kubectl set image` 完成部署 | 端到端打通 |
| W11D6 | — | 加分支保护：push 到 main 前必须 CI 通过；故意提交坏代码验证被拦 | **改一行代码 push，1 分钟后线上生效** |
| W11D7 | — | 复盘，提交，快照 `week11-done` | commit + 快照 |

---

# 第 12 周 · LLM 基础（辅线开始）

**本周目标**：能稳定调 API，能控制成本，能吐结构化数据
**周末产出**：一个命令行小工具

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W12D1 | 《LangChain全讲》[BV1nDMJzbEGm](https://www.bilibili.com/video/BV1nDMJzbEGm) → 大模型基础与 API 调用（40 min） | 申请 DeepSeek/通义 API key；用原生 HTTP 调一次，打印 usage | 一次成功调用 + token 消耗 |
| W12D2 | 同上 → Prompt 与消息角色（40 min） | 对比 system/user 角色差异；试 zero-shot vs few-shot | 两个版本的输出对比 |
| W12D3 | 同上 → 结构化输出（40 min） | 用 JSON mode 让它返回固定 schema；写 pydantic 校验 | 解析成功率 100% |
| W12D4 | 同上 → 流式与异常（40 min） | 实现流式打印；加超时、重试、限流 | 断网情况下能优雅报错 |
| W12D5 | 尚硅谷《2026版 LangChain》[BV1rv7A6oEeP](https://www.bilibili.com/video/BV1rv7A6oEeP) 挑"成本控制"相关 | 算成本：1000 次调用多少钱；写一个成本估算函数 | 一个能算出月成本的脚本 |
| W12D6 | — | 做命令行工具：输入一段中文，输出 `{摘要, 关键词, 情绪}` JSON | 可运行的 CLI + README |
| W12D7 | — | 复盘，提交，快照 `week12-done` | commit + 快照 |

---

# 第 13 周 · RAG

**本周目标**：讲清楚 RAG 全链路，并做一个能用的问答
**周末产出**：PDF 手册问答机器人（带引用）

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W13D1 | 马克《RAG 工作机制详解》[BV1JLN2z4EZQ](https://www.bilibili.com/video/BV1JLN2z4EZQ)（17 min）+ 《零基础玩转RAG》[BV1hMMuzEEVe](https://www.bilibili.com/video/BV1hMMuzEEVe) 前 40 min | 画出完整链路：切分→embedding→入库→检索→重排→拼上下文→生成 | **一张 RAG 链路图**（面试要用） |
| W13D2 | 同上（40 min） | 文档切分实验：固定长度 vs 按标题 vs 按语义，对比三种效果 | 三种切分的 chunk 数量与内容对比 |
| W13D3 | 同上（40 min） | 装 Chroma 或 Qdrant；embedding 入库；跑一次相似度检索 | 检索 top3 结果相关性判断 |
| W13D4 | 同上（40 min） | 加 rerank（可用 bge-reranker）；对比有无 rerank 的命中率 | 命中率数字对比 |
| W13D5 | 同上（40 min） | 生成时带引用来源；加"不知道就说不知道"的约束 | 引用能点回原文页码 |
| W13D6 | — | 完整项目：拿一份 50 页以上 PDF 做问答；自测 20 个问题算准确率 | **准确率数字 + 失败案例分析** |
| W13D7 | — | 把 RAG 服务容器化，部署到自己 k3s | 一个可访问的 URL |

---

# 第 14 周 · Agent 与工具调用（**作品 3**）

**本周目标**：Agent 能自己调工具查问题
**周末产出**：运维值班助手

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W14D1 | 吴恩达《MCP 教程》[BV1qkHrzHEh4](https://www.bilibili.com/video/BV1qkHrzHEh4)（约 1.7h，分两次看） | 理解 MCP 的 server/client/tool 三层；跑一个官方 demo | 能说出 MCP 和 Function Calling 的关系 |
| W14D2 | 继续 MCP 后半 | 写一个最简 MCP server（暴露"查当前时间"这种工具） | server 能被客户端调用 |
| W14D3 | 马克《A2A协议解析》[BV1GC7hzKEX9](https://www.bilibili.com/video/BV1GC7hzKEX9)（35:45） | **手写 100 行 ReAct 循环**（不用框架）：思考→调工具→观察→再思考 | 能跑通的 `react.py` |
| W14D4 | — | 封装三个运维工具：`kubectl get pods`、`kubectl logs`、查 Prometheus 指标 | 三个工具函数 + 单元测试 |
| W14D5 | — | 接入 Agent；处理"工具返回空""参数错""超时"三种失败 | 失败重试与降级逻辑 |
| W14D6 | 老陈打码《Dify 快速通关》[BV1LFwNeKEkq](https://www.bilibili.com/video/BV1LFwNeKEkq)（约 2.4h，倍速看） | 用 Dify 搭一个可视化版本；对比"手写 vs Dify"的差异 | 两个版本都能演示 |
| W14D7 | — | 演示：问"服务为什么 502"，Agent 自己查 Pod→查日志→给结论 | **录一段 3 分钟演示视频** |

---

# 第 15 周 · 简历与项目包装

**本周目标**：三个项目能讲、能演示、有数字
**周末产出**：一页简历 + 三个可点的仓库

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W15D1 | — | 三个项目逐个补 README：架构图、一键启动、截图 | 三个 README 都有架构图 |
| W15D2 | — | 给每个项目补"踩坑记录"章节（面试就聊这个） | 每个项目 >= 3 条坑 |
| W15D3 | — | STAR 写法：每个项目写成"背景/任务/行动/结果"，结果必须带数字 | 三段 STAR 文字 |
| W15D4 | — | 简历初稿（一页）：技能、项目、实习、教育 | 一页 PDF |
| W15D5 | — | 投递清单：20 家目标公司（To B 集成商、云厂商交付岗、AI 应用公司） | 一份 Excel/表格 |
| W15D6 | — | 找同学模拟面试 1 次，全程录音 | 录音 + 自评 |
| W15D7 | — | 复盘：改简历、改项目描述 | 简历 v2 |

---

# 第 16 周 · 面试冲刺

| 天 | 看 | 做 | 交 |
|---|---|---|---|
| W16D1 | — | 网络与 Linux 八股 10 题 | 能口述不求人 |
| W16D2 | — | 容器与 K8s 八股 10 题 | 同上 |
| W16D3 | — | 场景题：客户环境无外网怎么部署、系统变慢怎么查、上线出事怎么回滚 | 每题写 200 字答案 |
| W16D4 | — | AI 八股：RAG 链路、Function Calling、Agent 与 Chatbot 区别、怎么评估 | 同上 |
| W16D5 | — | 模拟面试 2 次（我或同学），限时 40 分钟 | 改进清单 |
| W16D6 | — | 补漏：把两次模拟暴露的问题逐个解决 | 问题清零 |
| W16D7 | — | 开始投递 | **第一批投出去** |

---

## 时间核算

| 项 | 数值 |
|---|---|
| 总天数 | 112 天（16 周） |
| 纯净观看时长 | 约 51 小时 |
| 动手时长 | 约 110 小时 |
| 复盘写作 | 约 32 小时 |
| **总计** | **约 193 小时**（每周 12 小时，比原计划 15–20 小时还宽松） |

如果某周事情多，**砍视频不砍动手**。视频是辅助，动手才是产出。

---

## 每周日必做四件事

1. `notes/weekNN.md` 写完
2. `git commit` + `git push`
3. VMware 打快照 `weekNN-done`
4. 在 `README.md` 的进度看板里把那周打勾
