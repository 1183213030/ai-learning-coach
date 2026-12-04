# 公开 / 私有 双仓库分工

## 一句话

GitHub **不支持**把仓库里的单个文件夹设为私有。所以本项目用双仓库：**协议与代码公开，个人学习数据进私有仓库。**

## 两个仓库

| 仓库 | 可见性 | 内容 |
|---|---|---|
| `ai-learning-coach`（本仓库） | Public | `SKILL.md` 协议、`references/`、`knowledge/` 概念契约、`library/` 索引、`templates/`、`evals/`、`docs/` |
| `ai-learning-coach-private` | Private | `state/`（画像 / 进度 / 课时 / 会话 / 学科图谱）＋ `学习资料/`（双轨总纲、学习清单、JD 定制计划、培养体系对照、状态账本） |

私有仓库地址：<https://github.com/1183213030/ai-learning-coach-private>

## 本仓库的三条规则

1. `state/` 除 `README.md` 外全部被 `.gitignore` 忽略，新增课程记录不会误提交到公开仓库。
2. 任何个人数据（学习进度、错题、画像、面试素材、账号配置）只进私有仓库。
3. 提交前自检：`git status` 里不应出现 `state/` 下的文件。

## 日常同步

在公开仓库根目录执行：

```bash
bash scripts/sync-state.sh ../ai-learning-coach-private
```

脚本会把 `state/` 复制到私有仓库、提交并推送；私有仓库里手改的内容也会被下一次同步覆盖，所以**以公开仓库的 `state/`（或私有仓库，二者选一个）为准**，不要两边同时改。

## 历史说明

拆分前 `state/` 曾经在公开仓库被跟踪过，因此旧提交历史里仍能查到当时的内容。要彻底清除需要重写历史并强推（`git filter-repo`），属于破坏性操作；如果历史里出现过凭据，请先作废再处理。
