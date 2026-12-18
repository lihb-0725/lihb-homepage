---
title: "开张：个人主页上线"
date: 2026-12-18T12:00:00+01:00
draft: false
tags: ["随笔", "本站"]
categories: ["心情"]
summary: "这个小站今天正式上线了 —— 用 Hugo + PaperMod 搭的静态博客，内容托管在 GitHub，通过 Cloudflare 发布。"
---

欢迎来到我的个人主页 👋

这个小站今天正式上线了。它大概会是这样一个地方：

- **博客文章** —— 技术笔记、折腾记录、生活随笔
- **项目与应用** —— 我做的小工具、App 和开源作品
- **资源分享** —— 整理过的资料、工具与链接

## 技术栈

| 部分 | 选型 |
|---|---|
| 静态站点生成 | [Hugo](https://gohugo.io/)（单文件可执行，构建飞快） |
| 主题 | [PaperMod](https://github.com/adityatelange/hugo-PaperMod) |
| 内容管理 | Markdown 文件 + Git 版本管理 |
| 托管 | GitHub 仓库 → Cloudflare Pages |
| CDN / HTTPS | Cloudflare |

## 怎么更新

写一篇新文章，就是新增一个 Markdown 文件：

```bash
hugo new content posts/my-new-post.md
# 编辑文件，然后
git add -A && git commit -m "新文章" && git push
```

推送后 Cloudflare 会自动重新构建，大约一分钟后全世界都能看到。

后续还会陆续加上更多文章和资源，欢迎常来看看。
