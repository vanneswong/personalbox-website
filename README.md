# 物品盒官网 · personalbox-website

物品盒（PersonalBox）的静态官方网站，纯 HTML / CSS / JS，无构建步骤，部署在 Vercel。

- 生产地址（占位）：https://personalbox.vercel.app
- 页面：`index`、`features`、`deploy`、`tech`、`api`、`faq`、`404`
- 配图：全部由 `art/` 下的 HTML 通过 Chromium 截图生成，脚本为 `scripts/render.sh`

## 本地预览

```bash
python3 scripts/serve.py          # http://localhost:4173
```

`serve.py` 支持 Vercel 的 cleanUrls（`/features` → `features.html`）。也可以直接用任意静态服务器，但链接使用无扩展名形式。

## 修改域名

站点内所有 canonical、Open Graph、JSON-LD、sitemap 与 llms.txt 都使用 `https://personalbox.vercel.app`。
换成正式域名时，在项目根目录执行：

```bash
grep -rl 'personalbox.vercel.app' --exclude-dir=.git --exclude-dir=art . \
  | xargs sed -i 's/personalbox\.vercel\.app/your-domain.com/g'
```

然后同步更新 `robots.txt`、`sitemap.xml` 与 `llms.txt` 中的地址。

## 重新生成配图

```bash
./scripts/render.sh
```

需要本地安装 Chromium / Chrome。图片源文件在 `art/`，输出到 `assets/img/`：

| 输出 | 来源 | 用途 |
| --- | --- | --- |
| `hero-light.png` / `hero-dark.png` | `art/hero.html` | 首页主视觉 |
| `phone.png` | `art/phone.html` | 手机端展示 |
| `detail.png` | `art/detail.html` | 物品详情 |
| `architecture.png` | `art/architecture.html` | 技术架构 |
| `data-model.png` | `art/data-model.html` | 数据模型 |
| `deploy-paths.png` | `art/deploy-paths.html` | 三种部署方式 |
| `og.png` | `art/og.html` | 社交分享卡片 |
| `apple-touch-icon.png` | `art/icon.html` | 主屏幕图标 |

`assets/img/app/` 是从主项目复制的真实界面截图；`art/src/` 仅供渲染脚本使用，不参与部署。

## 部署到 Vercel

1. 将本目录推送到 Git 仓库；
2. 在 Vercel 中 Import Project，Framework Preset 选择 **Other**；
3. Build Command 留空，Output Directory 保持 `.`；
4. Deploy。

`vercel.json` 已配置：

- `cleanUrls`：无 `.html` 扩展名访问；
- 全站安全响应头（CSP 使用内联主题脚本的 SHA-256 哈希）；
- 静态资源缓存策略；
- `/docs`、`/install` 等旧地址重定向到 `/deploy`。

> 若修改了页面头部的内联主题脚本，需要同步更新 `vercel.json` 中 CSP 的 `sha256-...` 哈希。

## SEO / GEO

- 每页独立的 title、description、canonical、Open Graph 与 Twitter Card；
- JSON-LD：`WebSite`、`Organization`、`SoftwareApplication`、`TechArticle`、`HowTo`、`APIReference`、`FAQPage`、`BreadcrumbList`；
- `sitemap.xml`、`robots.txt`（显式允许主流 AI 抓取器）；
- `llms.txt` 与 `llms-full.txt` 为语言模型提供结构化摘要；
- 语义化 HTML、单一 h1、图片 alt、跳转链接、`prefers-reduced-motion` 支持。

## 目录

```
.
├── index.html / features.html / deploy.html / tech.html / api.html / faq.html / 404.html
├── assets/
│   ├── css/site.css
│   ├── js/site.js
│   └── img/            # 生成的配图与真实截图
├── art/                # 配图 HTML 源文件（不部署）
├── scripts/
│   ├── render.sh       # Chromium 截图
│   └── serve.py        # 本地预览
├── robots.txt / sitemap.xml / llms.txt / llms-full.txt
├── site.webmanifest
└── vercel.json
```

## 许可

网站代码与文案用于介绍 MIT 许可的 PersonalBox 项目。
