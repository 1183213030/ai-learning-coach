# state/ — 个人学习数据已迁移到私有仓库

本目录的个人数据（学习者画像、当前进度、课时记录、会话日志、学科图谱）**不再进入公开仓库**，统一由私有仓库维护：

- 私有仓库：<https://github.com/1183213030/ai-learning-coach-private>（内容对应本仓库的 `state/`）
- 公开仓库只保留本说明文件；`.gitignore` 已忽略 `state/` 下其它内容

## 含义变化

- 协议与代码：看本仓库（公开）。
- 学习进度与资料：看私有仓库（仅自己可见）。

## 本地怎么用

把私有仓库克隆到与本仓库同级的目录：

```bash
git clone https://github.com/1183213030/ai-learning-coach-private ../ai-learning-coach-private
```

然后把 `state/` 指过去（二选一）：

```bash
# A. 软链接（Linux / macOS）
rm -rf state && ln -s ../ai-learning-coach-private/state state
# Windows 管理员 CMD:  rmdir /s /q state && mklink /D state ..\ai-learning-coach-private\state

# B. 用同步脚本（不建链接，直接双向复制+提交）
bash scripts/sync-state.sh ../ai-learning-coach-private
```

## 提醒

如果曾经在公开仓库提交过带凭据的文件，仅删除文件不够——历史里仍然看得到，必须先更换凭据。
