---
title: "关于本站"
tags: ["信息"]
description: "Gitext 是什么，以及它围绕的三件事：文章发布、文章管理、评论。"
layout: post
---

![2026-12-24-193615.png](https://gt.hijoe.net/assets/2026-12-24-193615.png)

Gitext 是一个跑在 GitHub Pages 上的个人博客：源码就是 [github.com/bestop/gitext](https://github.com/bestop/gitext) 这个仓库，文章推送到 `main` 分支后自动构建发布——没有服务器，没有数据库。本站的日常围绕三件事：

## 文章发布

写文章全程不需要命令行。点导航里的「登录」进入[在线编辑器](https://gt.hijoe.net/admin/)，在浏览器里直接写：

- Markdown 写作，实时预览，工具栏覆盖加粗、标题、链接、代码等常用格式（Ctrl+B / Ctrl+I）；
- 图片拖拽即可上传，自动压缩并去掉 EXIF/GPS 等隐私信息，直接插入光标处；
- 保存即提交到 GitHub，Pages 约 1–3 分钟后自动上线。

登录用的是 GitHub fine-grained 令牌，只授予本仓库的 Contents 读写权限，令牌仅存在浏览器里，随时可在 GitHub 撤销。

## 文章管理

写完之后同样在编辑器里管理：改标题、换标签、更新描述，或直接删除。站点侧配合：

- **标签**：按主题归类（见导航「标签」）；
- **存档**：按年份浏览全部文章；
- **搜索**：构建时生成全文索引，浏览器本地检索，不依赖任何第三方服务；
- **草稿**：编辑器自动保存草稿，误关页面也能恢复，还有未保存提醒和编辑冲突提示。

以上操作在手机浏览器上同样可以完成。

## 评论

评论基于 [giscus](https://giscus.app/zh-CN)：每篇文章对应本仓库 Discussions 里的一个讨论（Announcements 分类），按文章路径自动匹配，访客用自己的 GitHub 账号登录即可评论，无需另外注册账号。

---

想搭建一个一样的网站？[仓库的 README](https://github.com/bestop/gitext) 里有一份面向新手的完整克隆指南。
