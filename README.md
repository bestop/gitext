# Gitext

基于 [Jekyll](https://jekyllrb.com) 和 [minima](https://github.com/jekyll/minima) 主题，推送到 `main` 后由 GitHub Pages 自动构建发布。没有服务器、没有数据库，所有内容都在这个仓库里。

`_posts`、`assets`、`images` 下所有文件版权所有，未经授权请勿使用。

本站的日常围绕三块：**文章发布**、**文章管理**、**评论**。

## 文章发布

发布一篇文章全程无需命令行：打开 **<https://gt.hijoe.net/admin/>**（导航「登录」），在浏览器里直接写文章、传图片——保存即提交到 GitHub，Pages 约 1–3 分钟后自动上线。

| 标签 | 能做什么 |
| --- | --- |
| 文章 | 新建 / 编辑 / 删除。`.md` 文章：标题、标签、描述表单 + Markdown 实时预览 + 格式工具栏（加粗、标题、链接、代码等，Ctrl+B/I） |
| 页面 | 根目录 `.md` 页面、`_config.yml`、编辑器自身（`admin/editor.js` / `index.html`）的源码编辑 |
| 图片 | 拖拽批量上传；写文章时可直接点工具栏「📷 图片」选本地图片，自动优化后插入光标处 |

其他特性：草稿自动保存（意外关闭后可恢复）、未保存标记、编辑冲突提示、深浅色主题、手机端可用。

### 登录方式

- **fine-grained 令牌（唯一方式，约 30 秒）**：登录页按钮直达 GitHub fine-grained 令牌生成页——
  Repository access 只选本仓库，Permissions 只给 `Contents: Read and write`，生成后粘贴即可。
  权限最小化（不碰其他仓库、不含元数据与秘钥权限），令牌只存在浏览器里（localStorage），之后自动登录；
  随时可在 GitHub 撤销，也可设置有效期，到期重新生成一个即可。

> 编辑器是纯前端单页应用（`admin/index.html` + `admin/editor.js`），零依赖、无第三方服务，
> 所有读写直连 api.github.com。浏览器 CDN 缓存 10 分钟，改版后偶有新旧混载，均会优雅降级。

## 文章管理

写完之后同样在编辑器里管理：改标题、换标签、更新描述，或直接删除。站点侧配套：

- **标签**（`/tag/`）：按主题归类，每篇文章带 `tags:`；
- **存档**（`/archive/`）：按年份列出全部文章；
- **搜索**（`/search/`）：构建时生成全文索引（`search.json`），浏览器本地检索，不依赖第三方服务；
- **描述**：新文章建议带 `description:`，分享摘要和搜索摘要都用它。

## 评论

评论用 [giscus](https://giscus.app/zh-CN)：评论保存在本仓库的 Discussions（Announcements 分类），按文章路径匹配，一篇文章一个讨论，访客用 GitHub 账号登录评论。[giscus app](https://github.com/apps/giscus) 必须保持安装在本仓库上，否则评论区报错；仓库 ID、分类 ID 写在 `_layouts/post.html` 末尾。

## 新手指南：克隆一个一样的网站

从零搭一个和本站一样的博客，按顺序做：

1. **建仓库**：`git clone https://github.com/bestop/gitext.git myblog && cd myblog`，删掉 `.git` 后 `git init` 并推到你自己的空仓库（也可以直接在 GitHub 上 Fork）。
2. **清内容**：删掉或替换 `_posts/` 里的文章、`assets/` 和 `images/` 里的图片（注意版权，本站内容未经授权勿用）。
3. **改配置**：编辑 `_config.yml`，把 `title`、`description`、`url`、`domain`、`copyright`、`github_repo` 换成你自己的。
4. **域名**：不用自定义域名就删掉根目录的 `CNAME`；要用的话把文件内容换成你的域名并配置 DNS 解析。
5. **开 Pages**：仓库 Settings → Pages → Build and deployment，Source 选 `main` 分支 root。几分钟后站点即上线，地址是 `https://<用户名>.github.io/<仓库名>/`（自定义域名则用你自己的）。
6. **开评论**：仓库 Settings 勾选 Discussions；到 [giscus.app](https://giscus.app/zh-CN) 填入你的仓库名（分类选 Announcements），把生成的仓库 ID 和分类 ID 替换 `_layouts/post.html` 末尾的对应字段；再到 [giscus app](https://github.com/apps/giscus) 把应用安装到你的仓库。
7. **登录编辑器**：访问 `https://你的域名/admin/`，按上文「登录方式」用 fine-grained 令牌登录，之后写文章、传图片全在浏览器里完成。

## 本地预览

```sh
bundle install
bundle exec jekyll serve      # http://127.0.0.1:4000
```

需要 Ruby 3.1+（GitHub Pages 目前用 3.3 构建）。GitHub Pages 部署时使用它自己的 Jekyll 和插件版本，
不读取本仓库的 `Gemfile`；`Gemfile.lock` 只影响本地预览。

## 目录

| 路径 | 作用 |
| --- | --- |
| `_posts/` | 文章。文件名 `YYYY-MM-DD-标题.md`，新文章建议带上 `description:`（分享摘要和搜索摘要都用它） |
| `_layouts/`、`_includes/` | 页面模板。`_includes/seo.html` 包装 `jekyll-seo-tag`，负责文章描述兜底和 `og:image`；`_includes/header.html`、`footer.html`、`home.html` 按 `skin:` 渲染两种皮肤，都在导航「关于」后加了「登录」入口 |
| `admin/` | 网页编辑器（见上），静态文件，不参与构建 |
| `assets/`、`images/` | 图片。`assets/vendor/` 是站内托管的第三方脚本（Vue）；`assets/papermod.scss` 是 PaperMod 皮肤的样式 |
| `search.html` + `search.json` | 站内搜索：构建时生成全文索引，浏览器本地检索，不依赖第三方服务 |

## 配置

- **站点皮肤**：`_config.yml` 里的 `skin:` 二选一——
  - `papermod`：参照 [tumutanzi.com](https://tumutanzi.com)（Hugo PaperMod）的观感：720px 窄栏、60px 无边框头部、悬停上浮的文章卡片、深色代码块、跟随系统深浅色；
  - `minima`：Jekyll [minima](https://github.com/jekyll/minima) 主题的经典简洁风格。

  编辑器右上角「主题」按钮可一键切换（提交 `_config.yml`，Pages 约 1–3 分钟生效）。

- `_config.yml`：`plugins:` 列出启用的插件（必须都在 [GitHub Pages 白名单](https://docs.github.com/en/pages/configuring-a-pages-jekyll-site) 内）；
  `defaults:` 给文章自动补 `layout: post`；`header_pages:` 控制导航菜单及顺序（「登录」入口见 `_includes/header.html`）。
- 想统计访问量，把 `google_analytics: G-XXXXXXXXXX`（GA4 的衡量 ID）取消注释即可。
