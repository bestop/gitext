# Gitext

[gt.hijoe.net](https://gt.hijoe.net) 的源码，基于 [Jekyll](https://jekyllrb.com) 和 [minima](https://github.com/jekyll/minima) 主题，推送到 `main` 后由 GitHub Pages 自动构建发布。

`_posts`、`assets`、`images` 下所有文件版权所有，未经授权请勿使用。

## 在线编辑器（推荐入口）

打开 **<https://gt.hijoe.net/admin/>**，在浏览器里直接写文章、传图片、改页面——保存即提交到 GitHub，
Pages 约 1–3 分钟后自动上线，全程无需命令行。

| 标签 | 能做什么 |
| --- | --- |
| 文章 | 新建 / 编辑 / 删除。`.md` 文章：标题、标签、描述表单 + Markdown 实时预览 + 格式工具栏（加粗、标题、链接、代码等，Ctrl+B/I）；2007–2017 的 `.html` 旧文以源码方式编辑 |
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
| `_posts/` | 文章。文件名 `YYYY-MM-DD-标题.md`，新文章建议带上 `description:`（分享摘要和搜索摘要都用它）；早期文章为 `.html` 后缀 |
| `_layouts/`、`_includes/` | 页面模板。`_includes/seo.html` 包装 `jekyll-seo-tag`，负责文章描述兜底和 `og:image` |
| `admin/` | 网页编辑器（见上），静态文件，不参与构建 |
| `assets/`、`images/` | 图片。`assets/vendor/` 是站内托管的第三方脚本（Vue） |
| `search.html` + `search.json` | 站内搜索：构建时生成全文索引，浏览器本地检索，不依赖第三方服务 |
| `sal.html` | 薪资计算器（`/sal.html`），独立页面，样式由 `tools/sal/` 生成到 `assets/sal.css` |
| `tools/` | 本地工具，不会被发布 |

## 配置

- `_config.yml`：`plugins:` 列出启用的插件（必须都在 [GitHub Pages 白名单](https://docs.github.com/en/pages/configuring-a-pages-jekyll-site) 内），
  `defaults:` 给文章自动补 `layout: post`。
- 想统计访问量，把 `google_analytics: G-XXXXXXXXXX`（GA4 的衡量 ID）取消注释即可。
- 评论用 [giscus](https://giscus.app/zh-CN)：评论保存在本仓库的 Discussions（Announcements 分类），按文章路径匹配，访客用 GitHub 账号登录评论。[giscus app](https://github.com/apps/giscus) 必须保持安装在本仓库上，否则评论区报错；仓库 ID、分类 ID 写在 `_layouts/post.html` 末尾。

## 工具（编辑器之外的备选）

新建文章（生成带 `description` 字段的模板并打开编辑器）：

```sh
./newpost.rb "文章标题"
```

优化图片（超大照片缩到 1600px、去掉 EXIF/GPS、修正伪装成 `.jpg` 的 PNG、压缩截图）：

```sh
pip install pillow numpy
python3 tools/optimize_images.py .            # 预览
python3 tools/optimize_images.py . --apply    # 执行
```

上传新照片后跑一遍即可，文件名不变，文章里的链接不用改。
（在线编辑器上传图片时已自动做同样的优化，本地工具用于批量处理历史图片。）

修改 `sal.html` 里的样式类名后，重新生成 CSS：

```sh
tools/sal/build.sh
```
