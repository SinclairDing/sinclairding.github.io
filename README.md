# beyeting' blog

基于 Jekyll 和 Chirpy 的中文个人博客。已发布到 <https://sinclairding.github.io/>，源码仓库为 <https://github.com/SinclairDing/sinclairding.github.io>。原博客四篇公开文章及配图已恢复到本工程，没有修改 `blog.beyeting.com` 的域名或内容。

## 环境与来源

- Ruby：版本见 `.ruby-version`（本工程使用 3.4.13）。
- Chirpy：7.6.0，固定在 `Gemfile`；Jekyll 和其余依赖由 `Gemfile.lock` 锁定。
- 官方 Starter：<https://github.com/cotes2020/chirpy-starter>，基础文件来源提交 `beffc88713242da8bf49325674be38d171071213`。
- 主题说明：<https://chirpy.cotes.page/posts/getting-started/>。

这台电脑的 Ruby 环境位于 `.tools/ruby`，只供本地使用，不会进入 Git。PowerShell 脚本优先使用它，其次使用 PATH 中的 Ruby。

当前电脑已补齐 Devkit 和链接检查器使用的 libcurl。换机后，本地 HTMLProofer 还需要 libcurl；使用 RubyInstaller 的 Devkit 终端初始化 MSYS2 后，执行 `pacman -S --needed mingw-w64-ucrt-x86_64-curl`。这不影响普通预览，GitHub Actions 的 Ubuntu 环境也不依赖这套 Windows 库。

换到另一台 Windows 电脑时，可从 <https://rubyinstaller.org/downloads/> 安装对应版本的 Ruby+Devkit，或将官方便携版解压到 `.tools/ruby`，确保存在 `.tools/ruby/bin/ruby.exe`。如使用原生 gem 编译，需要 RubyInstaller 的 Devkit。

## 本地预览

在 PowerShell 中进入本工程目录：

```powershell
cd C:\Users\beyeting\Documents\ChatGPT\Site\beyeting-blog
```

首次运行或依赖发生变化时安装依赖：

```powershell
.\tools\install.ps1
```

启动博客：

```powershell
.\tools\preview.ps1
```

打开 <http://127.0.0.1:4000>，终端保持运行，按 `Ctrl+C` 停止。端口被占用时使用 `.\tools\preview.ps1 -Port 4001`。脚本使用轮询检测修改，不需要 Windows 可选的 `wdm` 扩展。

若 Windows PowerShell 提示“在此系统上禁止运行脚本”，使用下面的命令启动；执行策略仅对该次 PowerShell 进程生效：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\tools\preview.ps1"
```

Linux/macOS 可安装相同版本的 Ruby，然后运行：

```bash
bundle install
bundle exec jekyll serve
```

## 日常修改

| 内容 | 位置 |
| --- | --- |
| 标题、副标题、语言、时区、头像等 | `_config.yml` |
| 文章 | `_posts/YYYY-MM-DD-英文短名.md` |
| 关于页 | `_tabs/about.md` |
| 联系方式 | `_data/contact.yml` |
| 文章作者 | `_data/authors.yml`，默认作者在 `_config.yml` 中设置 |
| 图片 | `assets/img/` |

新文章可以使用下面的 Front Matter，然后在其后继续编写 Markdown：

```yaml
---
title: 今天想记下的事
date: 2026-12-03 10:00:00 +0800
categories: [碎碎念]
tags: [日常]
---
```

在正文后继续编写 Markdown。日期应填写实际发布时间；未来日期的文章默认不会出现在正式构建中。修改 `_config.yml` 后需要重启预览。

`url` 是最终站点的协议和域名，不带结尾斜杠；`baseurl` 是部署子路径，例如 `/my-blog`，部署到域名根目录时留空。预览时无需填写原博客域名。正文中的站内链接使用 Liquid 的 `relative_url` 过滤器，本地图片使用 `/assets/img/...`，由 Chirpy 处理项目子路径。

评论、统计和社交账户默认关闭。头像和站点图标已从原博客恢复，原文件分别存放在 `assets/img/avatar/avatar.jpg` 和 `assets/img/favicons/`，展示时不依赖原站。标签页图标、Apple 触屏图标和 PWA 图标都使用原站文件，并支持项目子路径。主题保留默认页脚，原站页脚定制尚未迁移。

### 从原博客恢复的文章

| 发布日期 | 文章 | 保留的路径 |
| --- | --- | --- |
| 2025-04-05 | 生与死 | `/posts/sys/` |
| 2025-03-06 | 善意的竞争 | `/posts/sydjz/` |
| 2024-07-19 | 北京之旅的回望 \| 为什么是王小波 | `/posts/wsmswxb/` |
| 2023-12-28 | 利兹与青鸟 | `/posts/lzyqn/` |

以上内容从原站公开页面恢复：保留正文段落 HTML、精确发布时间、分类、空标签状态、封面和正文配图。文章文件是带 Jekyll Front Matter 的 `.md` 文件，正文保留 HTML 以避免改写原文；这不是原始 Markdown 源码。四张原图已保存到 `assets/img/posts/`，无需从旧域名加载。演示文章和占位封面已移除。

修改头像配置后需要重启预览。浏览器可能缓存旧 favicon；如果标签页图标未更新，可关闭该标签页后重新打开，或使用无痕窗口检查。

标签页优先使用 `assets/img/favicons/favicon-round.svg`：它嵌入原站图像，通过 SVG 圆形裁切保留透明四角。原始 PNG 和 ICO 文件保留为兼容性回退。

## GitHub Pages 部署

当前工程已初始化独立的 `main` 分支，`origin` 已配置为 `https://github.com/SinclairDing/sinclairding.github.io.git`。同名公开仓库已创建，Pages 已设置为 GitHub Actions，HTTPS 已启用。以下通用初始化示例适用于另起一个尚未初始化的工程；当前目录无需重复运行 `git init` 或 `git remote add`。

首次发布已通过手动运行 **Build and Deploy** 完成。后续在当前目录修改文章或配置后，正常提交并推送即可自动构建发布，不要在日常提交信息中加入 `[skip ci]`：

```powershell
git add .
git commit -m "Update blog"
git push
```

在 <https://github.com/SinclairDing/sinclairding.github.io/actions> 查看进度，成功后访问站点。仅修改 README、LICENSE 或 .gitignore 的提交不会触发构建；需要重新发布时也可在 Actions 中手动运行工作流。

同一份源码可以交给 GitHub 构建，不要求你的电脑持续开机，也不要求在电脑上运行 Ruby。

1. 新建 GitHub 仓库。个人主页仓库通常命名为 `<用户名>.github.io`，项目仓库可以用其他名称。仓库可见性和 Pages 可用性取决于你的 GitHub 套餐。
2. **将本目录的内容作为仓库根目录**，不要在远程仓库外再包一层 `beyeting-blog`。根目录应直接包含 `Gemfile`、`_config.yml`、`.github`。本工程位于现有工作区的子目录，上传前请从本目录初始化独立仓库：

   ```powershell
   git init -b main
   git add .
   git commit -m "Set up Jekyll and Chirpy blog"
   git remote add origin https://github.com/你的用户名/你的仓库名.git
   ```

3. 在 GitHub 仓库的 **Settings → Pages → Build and deployment → Source** 中选择 **GitHub Actions**。
4. 在 `_config.yml` 中填写你自己的 `github.username`，然后提交并执行 `git push -u origin main`。已有远程提交时先按 Git 提示处理历史，不要强制覆盖。
5. 在 **Actions** 中查看 **Build and Deploy**。成功后，Pages 会给出站点地址；也可以在 Actions 页面手动触发。

流程使用 `.ruby-version` 和依赖锁文件，在 Ubuntu 上构建、检查内部链接、上传静态文件并发布。`url` 和 `baseurl` 由 GitHub Pages 提供，因此支持根站点和项目子路径。生成的 `_site` 不需要提交。此流程没有个人访问令牌，使用仓库的内置 `GITHUB_TOKEN`。

当前使用 GitHub 默认域名，没有添加 `CNAME`，也没有调整原博客 DNS。以后绑定自定义域名时，应先确认新站正常，再在 Pages 和 DNS 中配置域名。

## 自有服务器部署

Jekyll 构建后得到 HTML、CSS、JavaScript 和图片。生产服务器仅需 Nginx、Apache 等静态文件服务，不必运行 Ruby 或 `jekyll serve`。

Windows 生产构建示例（将域名换成最终部署地址）：

```powershell
.\tools\build.ps1 -Url 'https://your-domain.example'
```

输出位于 `_site`。如果部署到子路径：

```powershell
.\tools\build.ps1 -Url 'https://your-domain.example' -BaseUrl '/my-blog'
```

Linux/macOS 在 `_config.yml` 中填好 `url` 和 `baseurl` 后构建：

```bash
JEKYLL_ENV=production bundle exec jekyll build
```

上传 `_site` **内部的全部文件**到网站目录，根目录部署例如 `/var/www/beyeting-blog`；子路径部署则放在网站根目录对应的 `my-blog` 子目录。先上传到一个新目录并检查，再切换正式目录，可保留上一版用于回退。

Nginx 静态服务配置示意（域名和目录需替换；HTTPS 证书另行配置）：

```nginx
server {
    listen 80;
    server_name your-domain.example;
    root /var/www/beyeting-blog;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }
}
```

不要上传 `.tools`、`.bundle` 或源码目录来替代构建产物。

## 构建与检查

```powershell
.\tools\build.ps1
. .\tools\environment.ps1
Invoke-BlogBundle -Arguments @('exec', 'htmlproofer', '_site', '--disable-external')
```

构建和预览脚本会在非零退出码时报告失败。GitHub Actions 也会检查内部链接与图片路径；外部 CDN 是否可达不属于内部链接检查，发布前仍需通过浏览器确认。

依赖更新应单独进行并重新验证，不要删除锁文件来随意升级主题。需要补充 Linux 平台依赖时，可以在加载 `environment.ps1` 后执行：

```powershell
Invoke-BlogBundle -Arguments @('lock', '--add-platform', 'x86_64-linux')
```

## 本次验证记录（2026-12-03）

- 原文迁移核对：四篇文章共 46 个正文段落与原站渲染文本一致，标题和精确发布时间一致；四张配图的文件内容一致。根路径及项目子路径均通过检查，每套 12 个页面、23 个内部链接，搜索索引仅包含原站四篇文章。
- Windows Ruby 3.4.13、Jekyll 4.4.1、Chirpy 7.6.0 已完成依赖安装和生产构建。
- 根路径与 `/my-blog` 项目子路径均通过 HTMLProofer：每套 9 个页面、20 个内部链接，并检查图片和脚本。
- 浏览器已验证首页、文章、分类、标签、归档、关于页、中文搜索、明暗切换和窄屏侧栏导航。
- GitHub Actions 首次构建、内部链接检查及 Pages 发布均成功：[首次部署记录](https://github.com/SinclairDing/sinclairding.github.io/actions/runs/47051179281)。
- 线上首页、文章、分类、标签、归档、关于、搜索索引、RSS、头像及圆形 favicon 均返回 HTTP 200；头像和圆形 favicon 与源码文件一致。
- 线上浏览器交互复测受浏览器连接超时影响；前述交互已在本地验证。没有进行自有服务器部署或原域名迁移。本地预览需运行 `tools/preview.ps1` 启动。

## 许可

Starter 与 Chirpy 使用 MIT 许可，详见 `LICENSE`。主题默认页脚和文章授权信息仍为主题默认设置；正式发布自己的文章前可以按需调整。
