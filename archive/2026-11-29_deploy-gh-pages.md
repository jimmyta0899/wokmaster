# 归档：P2-10 部署重试与传输方式三路排查报告（2026-11-29 更新，INBOX v16 最终轮）

## 1. 任务概述
根据 INBOX v16 指令，本轮对 `gh-pages` 部署进行了最后的三路尝试（SSH、OpenSSL HTTPS、GitHub Git Data API），并严格遵守纪律：不 force push、不伪造成功、多次尝试失败后停下并写入 STATUS.md 等 Muse 裁决。

## 2. 三路尝试详细记录

### 路 1：首选 SSH
- **配置**：将 remote URL 改为 `git@github.com:jimmyta0899/wokmaster.git` 并尝试 `git ls-remote origin` / `git fetch`。
- **报错原文**：
  ```
  Host key verification failed.
  fatal: Could not read from remote repository.
  Please make sure you have the correct access rights and the repository exists.
  ```
- **判定**：本机无可用 SSH Key 或 SSH 端口受限。

### 路 2：备选 OpenSSL HTTPS
- **配置**：`git config --global http.sslBackend openssl`，恢复 HTTPS Token URL，重试 `git fetch origin gh-pages --depth=1`。
- **结果**：长耗时挂起 / 超时，与 schannel 表现一致，因远端包太大或网络协议栈限制无法拉取历史。

### 路 3：备选 GitHub API (Git Data API)
- **配置**：使用 Python 脚本调用 GitHub Git Data API（获取 ref、创建 blobs、创建 tree、创建 commit、更新 ref `refs/heads/gh-pages`）。
- **报错原文**：
  ```
  HTTPError 401 on /git/blobs: {"message":"Bad credentials","documentation_url":"https://docs.github.com/rest","status":"401"}
  ```
- **判定**：当前使用的 PAT (`github_pat_...`) 具有读权限（`GET /user` 成功 200），但缺少仓库写权限（Contents: write / Repo scope），导致创建 blobs 失败。

## 3. 纪律与最终结论
- 严格遵循 INBOX v16 规定：“如果上面三条路都走不通，停下来，在 STATUS.md 写清楚：每条路试了几次、每次的报错原文、用的什么配置，等 Muse 定。不要自行再试第 4 条路，不要 force push，不要删 gh-pages 远端历史。”
- 本地构建与测试保持通过状态（flutter build web release 成功，100/100 单测通过）。
- 部署已挂起，等待 Muse 提供具写权限的凭证或调整部署策略。
