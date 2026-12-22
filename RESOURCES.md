# B站学习视频清单（运维实施 + AI 应用）

> 数据来源：2026-12-22 通过 B站搜索接口实测抓取，按播放量排序后人工筛选
> 播放量为抓取时快照，会变
> 筛选原则：**短优先、动手优先、官方或技术号优先**，长课只挑章节看

---

## 先记住三条

1. **视频只解决"知道"，不解决"会"。** 每个视频看完必须立刻在虚拟机上做一遍，否则等于没看。
2. **"全网炸裂""白嫖""已跪""保姆级"开头的，八成是卖课引流。** 本文档已标注要避开的号。
3. **课程超过 20 小时的，不要从头看。** 按章节挑，缺什么补什么。

---

## 一、Linux 基础（第 1–2 周）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | 3天搞定Linux，1天搞定Shell，极速入门，快速通透 | 尚硅谷 | 合集 | 218 万 | [BV1WY4y1H7d3](https://www.bilibili.com/video/BV1WY4y1H7d3) |
| 备选 | Linux操作系统零基础入门学习-超级简单（运维基础） | siki学院 | 约 7.5h | 109 万 | [BV1pE411C7ho](https://www.bilibili.com/video/BV1pE411C7ho) |
| 查漏 | linux入门到精通，零基础入门linux系统运维 | 黑马程序员 | 约 39h | 140 万 | [BV1nW411L7xm](https://www.bilibili.com/video/BV1nW411L7xm) |

**怎么看**：只跟尚硅谷那套，看到"文件权限 + 进程管理 + 网络"三块就停。黑马那套 2018 年的，当字典查，别通读。
**别碰**：千锋 650 集（11000 分钟，看完你就毕业了）。

---

## 二、Shell 脚本（第 2–3 周）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | 【尚硅谷】Shell脚本从入门到实战 | 尚硅谷 | 约 2.8h | 52 万 | [BV1hW41167NW](https://www.bilibili.com/video/BV1hW41167NW) |
| 备选 | 常用的Linux命令介绍：13个基本命令和Shell脚本编程 | 于仕琪 | 25:30 | 38 万 | [BV1Uv4y127tU](https://www.bilibili.com/video/BV1Uv4y127tU) |

于仕琪是哈工大老师，25 分钟讲得很扎实，适合先建立直觉再看尚硅谷补语法。
**重点**：`set -euo pipefail`、函数、`getopts`、幂等这几块，视频里讲得浅，要自己写。

---

## 三、systemd 服务（第 1 周 D4）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | Linux Systemd完全入门｜一个视频搞懂systemd的使用 | 麦兜搞IT | 24:12 | 4.9 万 | [BV1Tz4y1s7QW](https://www.bilibili.com/video/BV1Tz4y1s7QW) |

24 分钟讲透 unit 文件、target、journalctl。看完就去写 `/etc/systemd/system/labweb.service`。

---

## 四、Nginx（第 3 周）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **先看** | 【GeekHour】30分钟Nginx入门教程 | GeekHour | 24:21 | 27 万 | [BV1mz4y1n7PQ](https://www.bilibili.com/video/BV1mz4y1n7PQ) |
| **深入** | 尚硅谷Nginx教程由浅入深 | 尚硅谷 | 约 4h | 115 万 | [BV1zJ411w7SV](https://www.bilibili.com/video/BV1zJ411w7SV) |
| 备选 | 项目下载、运行、配置、构建、打包、部署（前后端分离含nginx） | CodeSheep | 39:53 | 73 万 | [BV1uK411p7Bp](https://www.bilibili.com/video/BV1uK411p7Bp) |

GeekHour 那套 2023 年的，短且新，先看完能立刻用。尚硅谷那套只挑"反向代理""负载均衡""动静分离"三节。

---

## 五、Docker（第 4–5 周）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **先看** | 【GeekHour】30分钟Docker入门教程 | GeekHour | 26:08 | 47 万 | [BV14s4y1i7Vf](https://www.bilibili.com/video/BV14s4y1i7Vf) |
| **系统学** | Docker教程，3小时速通，docker部署到实战！ | 尚硅谷 | 约 3h | 49 万 | [BV1Zn4y1X7AZ](https://www.bilibili.com/video/BV1Zn4y1X7AZ) |
| 备选 | 40分钟的Docker实战攻略，一期视频精通Docker | 技术爬爬虾 | 39:28 | 77 万 | [BV1THKyzBER6](https://www.bilibili.com/video/BV1THKyzBER6) |

尚硅谷那套 2019 年的老版（`BV1gr4y1U7CY`，374 万播放）**别用**，docker 命令已经变了不少，看 2024 版的。

---

## 六、Kubernetes / k3s（第 6–7 周）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **先建立直觉** | k8s是什么？架构是怎么样的？6分钟快速入门 | 小白debug | 6:30 | 32 万 | [BV1Du4m137pK](https://www.bilibili.com/video/BV1Du4m137pK) |
| **入门** | Kubernetes一小时轻松入门 | GeekHour | 61:18 | 40 万 | [BV1Se411r7vY](https://www.bilibili.com/video/BV1Se411r7vY) |
| **系统学** | 【尚硅谷】Kubernetes（k8s）入门到实战教程丨全新升级完整版 | 尚硅谷 | 约 14h | 89 万 | [BV1GT4y1A756](https://www.bilibili.com/video/BV1GT4y1A756) |
| 备选 | Kubernetes(K8S) 入门进阶实战完整教程 | 黑马Java | 约 15h | 75 万 | [BV1Qv41167ck](https://www.bilibili.com/video/BV1Qv41167ck) |

**注意**：这些课都基于 K8s 1.18–1.20（2020 年前后），`Ingress` 的写法、`kubectl` 部分参数有变化。概念照学，命令以官方文档为准。
**建议**：你练的是 **k3s**，装法和课程不同，装完跟着课程理解对象模型即可。

---

## 七、监控告警 Prometheus + Grafana（第 8 周）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | 大厂是怎么监控 Java 项目的？保姆级教程｜Prometheus + Grafana | 程序员鱼皮 | 38:09 | 8.1 万 | [BV1QPYDztEtW](https://www.bilibili.com/video/BV1QPYDztEtW) |
| **系统学** | 【尚硅谷】Prometheus+Grafana+睿象云的监控告警系统 | 尚硅谷 | 约 2.3h | 19 万 | [BV1HT4y1Z7vR](https://www.bilibili.com/video/BV1HT4y1Z7vR) |
| 生产向 | 【2023年最新】企业监控Prometheus和Grafana生产实战 | 林哥Linux | 约 8.4h | 15 万 | [BV17v4y1H76R](https://www.bilibili.com/video/BV17v4y1H76R) |

鱼皮那 38 分钟是 2025 年的，场景贴近实际，先看。尚硅谷补告警规则写法。

---

## 八、Ansible（第 10 周）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | 【2025版】Linux教程，ansible自动化运维从入门到精通 | 智汇云校顾俊学长 | 约 2.5h | 5.7 万 | [BV1iBG1zMEK2](https://www.bilibili.com/video/BV1iBG1zMEK2) |
| 备选 | 【Ansible运维自动化】45节课带你轻松使用Ansible | 老男孩IT教育 | 约 11h | 6.8 万 | [BV1DY4y137Be](https://www.bilibili.com/video/BV1DY4y137Be) |

2025 版讲的是 collections 新写法，老男孩那套 2022 年还在用老的 playbook 结构，注意区分。

---

## 九、CI/CD · GitHub Actions（第 11 周）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | GitHub Actions工作流自动化的入门核心 | 技术蛋老师 | 15:51 | 8.2 万 | [BV1aT421y7Ar](https://www.bilibili.com/video/BV1aT421y7Ar) |
| 备选 | 为什么大佬都在用 Github Actions 做 CICD？ | Hucci写代码 | 10:02 | 7 万 | [BV1jNSEBiE6D](https://www.bilibili.com/video/BV1jNSEBiE6D) |

**这两个加起来 26 分钟，然后直接看官方文档。** GitHub Actions 的写法三天两头更新，视频参考价值有限，`docs.github.com/actions` 才是准的。

---

## 十、数据库备份恢复（第 9 周）

**B站这块质量很差**，搜出来的都是 2–16 分钟的零散片段，或者用 Navicat 点鼠标（对你没用）。诚实建议：

- 看文档：`dev.mysql.com/doc/refman/8.0/en/backup-and-recovery.html`
- 视频只需补一个概念：`mysqldump` 的逻辑备份和 `xtrabackup` 的物理备份区别
- 搜"MySQL 主从复制"能找到一些像样的，但**第 9 周你只需要会做"备份 → 删库 → 恢复"这个闭环**，不需要精通

---

## 十一、AI 大模型应用（第 12–14 周，辅线）

### 11.1 打底（先看这个）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | 【LangChain全讲】从底层原理出发，到项目实战全面解析 | langchain教程- | 约 3.4h | 104 万 | [BV1nDMJzbEGm](https://www.bilibili.com/video/BV1nDMJzbEGm) |
| **系统学** | 2026版LangChain教程，agent智能体rag项目 | 尚硅谷 | 约 21h | 314 万 | [BV1rv7A6oEeP](https://www.bilibili.com/video/BV1rv7A6oEeP) |
| Java 向 | 黑马程序员SpringAI+DeepSeek大模型应用开发实战 | 黑马程序员 | 约 8.5h | 104 万 | [BV1MtZnYtEB3](https://www.bilibili.com/video/BV1MtZnYtEB3) |

你 Python 更熟，走 LangChain 路线，**别碰 SpringAI 那套**（那是给 Java 后端的）。

### 11.2 RAG 原理（重点）

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | RAG 工作机制详解——一个高质量知识库背后的技术全流程 | 马克的技术工作坊 | 17:02 | 49 万 | [BV1JLN2z4EZQ](https://www.bilibili.com/video/BV1JLN2z4EZQ) |
| 实战 | 【零基础玩转RAG】从入门到实战 | 大模型RAG教程 | 约 2.5h | 90 万 | [BV1hMMuzEEVe](https://www.bilibili.com/video/BV1hMMuzEEVe) |

马克这个频道质量在线（A2A、MCP 都有硬货），17 分钟把 RAG 链路讲清楚了，**面试就按这个逻辑答**。

### 11.3 Agent 与 MCP

| 优先级 | 视频 | UP主 | 时长 | 播放 | 链接 |
|---|---|---|---|---|---|
| **必看** | 【吴恩达】MCP 教程（Model Context Protocol） | 吴恩达深度学习（搬运） | 约 1.7h | 3.7 万 | [BV1qkHrzHEh4](https://www.bilibili.com/video/BV1qkHrzHEh4) |
| 进阶 | A2A协议深度解析 - 第1部分：双Agent同步调用场景 | 马克的技术工作坊 | 35:45 | 7 万 | [BV1GC7hzKEX9](https://www.bilibili.com/video/BV1GC7hzKEX9) |
| 框架 | 零基础Coze与Dify教程，Agent智能体项目实战 | 尚硅谷 | 约 15h | 19 万 | [BV1toJ36YEnm](https://www.bilibili.com/video/BV1toJ36YEnm) |
| 可视化平台 | 全新2025企业级AI应用平台Dify快速通关系列教程 | 老陈打码 | 约 2.4h | 17 万 | [BV1LFwNeKEkq](https://www.bilibili.com/video/BV1LFwNeKEkq) |

**Dify 一定要会**——交付场景里客户要的是"能配置的 AI 应用"，不是让你手写代码。老陈打码那个 2.4 小时的够用。

---

## 十二、避坑清单（这些别点）

| 类型 | 特征 | 举例 |
|---|---|---|
| **卖课引流号** | 标题带"全网炸裂""白嫖""已跪""付费课内容""附课件代码"，播放量畸高但评论在问价格 | `大模型--`、`AI大模型基地`、`AI大模型课堂-卢菁老师`、`提示词工程`、`好课宣传委`、`大模型官方课程` |
| **WorkBuddy 系列** | 600 万+ 播放，43 节"付费课内容"，实际是工具推广 | `BV1rv4y167uC`、`BV1boqBBEENs` |
| **搬运吴恩达** | 号名五花八门（"吴恩达的AI课""吴恩达机器学习""吴恩达Agentic"），内容是真的但画质/字幕差 | 想省事就看，但要能分辨是不是原版 |
| **Navicat 点鼠标类** | 教你用图形界面备份，考试/面试都不考这个 | 数据库类里大量 |
| **2018 年前的 IT 课** | 还在讲 CentOS 6、iptables 手写规则、docker 1.x | 当历史看可以，别当教材 |

---

## 十三、时间预算

按"必看"清单算，纯观看时长：

| 阶段 | 内容 | 时长 |
|---|---|---|
| 第 1–3 周 | Linux + Shell + systemd + Nginx | 约 12h |
| 第 4–7 周 | Docker + K8s | 约 22h |
| 第 8–11 周 | Prometheus + Ansible + Actions | 约 7h |
| 第 12–14 周 | LangChain + RAG + MCP + Dify | 约 10h |
| **合计** | | **约 51h** |

按每周 15–20 小时、其中 1/3 用来看视频算，**正好覆盖 16 周**。剩下 2/3 时间全部用于动手。

**加速建议**：B站 1.5 倍速（技术课 1.25–1.5 倍不影响理解），跳过片头片尾和"点赞关注"。1 小时的课实际 35 分钟看完。

---

## 十四、看视频的正确姿势

```
看 10 分钟 → 暂停 → 在自己的虚拟机上敲一遍 → 出错了再回去看那段
```

**不要**：一口气看完 3 小时，然后发现什么都没记住。
**要**：每看完一个知识点，立刻在终端里复现，报错原文记到 `notes/blocked.md`。

面试官问"你 Docker 怎么学的"，你说"看了尚硅谷 3 小时"——没分。
你说"我把一个 Python 服务从 1.2 GB 镜像压到 180 MB，多阶段构建踩了三个坑"——这才是答案。
