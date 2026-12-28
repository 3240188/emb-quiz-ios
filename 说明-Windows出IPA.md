# 在 Windows 上搞定 iOS 安装包

**结论先说**：Windows 上编译不出 iOS 的 `.ipa`——iOS 的编译器、SDK、签名工具只随 Xcode 发布，只在 macOS 上运行。但可以用「免费的云端 macOS」编译 + 「Windows 本地签名安装」这个组合，全程不需要买 Mac。

流程分两段：
1. 把工程推到 GitHub，用 GitHub Actions 的免费 macOS 机器编译出**未签名**的 `EmbQuiz-unsigned.ipa`（约 3-5 分钟）。
2. 回到 Windows，用 **Sideloadly**（免费）登录你的 Apple ID，对这个 ipa 重签名并装进 iPhone。

---

## 一、云端编译（GitHub，免费）

1. 注册/登录 GitHub，新建一个 **Private** 仓库，名字随意（如 `embquiz`）。
2. 把本压缩包里的所有内容上传到仓库根目录（网页上「Add file → Upload files」直接拖进去即可，注意 `.github/workflows/build-ipa.yml` 也要传，它是隐藏目录，上传后检查一下仓库里有没有 `.github` 文件夹）。
3. 打开仓库的 **Actions** 页 → 左侧「Build unsigned IPA」→ 右侧「Run workflow」。
4. 等 3-5 分钟，任务变绿后点进这次运行，页面底部 **Artifacts** 里下载 `EmbQuiz-unsigned-ipa`。
5. 解压得到 `EmbQuiz-unsigned.ipa`，传到 Windows。

> 免费额度：私有仓库每月 2000 分钟，一次编译只花 5 分钟左右，够你用很久。
> 如果 Actions 报错，把报错日志贴给我，我按日志改工程配置。

## 二、Windows 签名安装（Sideloadly）

1. 装 iTunes（微软商店版即可，Sideloadly 需要它的驱动）和 [Sideloadly](https://sideloadly.io/)。
2. iPhone 用数据线连电脑，解锁并点「信任此电脑」。
3. 打开 Sideloadly：`IPA` 选刚下载的 ipa，`Apple account` 填你的 Apple ID（普通账号即可），点 Start，输入密码（如开了双重认证，会要你填一个 App 专用密码）。
4. 首次安装完成后，iPhone 上：**设置 → 通用 → VPN与设备管理 → 开发者App → 信任你的 Apple ID**。
5. iOS 16 及以上还需要先打开开发者模式：**设置 → 隐私与安全性 → 开发者模式 → 打开 → 重启手机**（装之前打开更顺）。

装好后桌面出现「嵌入式刷题」，完全离线，题库与安卓版一致。

## 三、必须知道的限制

- **免费 Apple ID 签名只有 7 天**，到期 App 打不开。把手机连回电脑，用 Sideloadly 重装一次（或点一下 Refresh）即可续 7 天，本地答题数据不会丢。
- 免费签名最多同时存在 3 个自签 App。
- 想长期不折腾，只有付费 Apple Developer 账号（$99/年）走 TestFlight，或上架 App Store。

## 四、如果连 GitHub 也不想用

- **Codemagic / Appcircle** 也有免费额度的 macOS 构建，流程类似，导入这个仓库即可。
- **借用一台 Mac** 5 分钟：装 Xcode → 新建 iOS App 工程 → 把 `Sources` 与 `Resources` 里的文件拖进去 → 选自己的 Apple ID 签名 → 运行。比云端更直观。
- 实在不想碰签名：就用已经发布的网页版，Safari「添加到主屏幕」，功能和这个 App 完全一样，只是需要联网。

## 五、工程结构

```
project.yml                     XcodeGen 工程描述（不用手动维护 .xcodeproj）
Sources/EmbQuizApp.swift        App 入口
Sources/ContentView.swift       WKWebView 外壳
Resources/index.html            题库与全部界面逻辑（单文件，含 210 题）
Resources/Assets.xcassets/      桌面图标
.github/workflows/build-ipa.yml 云端编译流水线
```
