奶蛙鼠标（overlay2 / small）

功能
- 保留 macOS 原生鼠标箭头
- 一只小奶蛙悬浮在箭头右下方并跟随移动
- 左键或右键点击时，奶蛙会轻微弹跳
- 菜单栏提供退出入口
- 不需要辅助功能权限；不拦截鼠标事件

在 Mac 上生成 DMG
1. 将整个 MilkFrogCursor 文件夹放到 Mac 上。
2. 首次使用，在终端执行：
   chmod +x build.command create-dmg.command
3. 双击 create-dmg.command（或在终端运行 ./create-dmg.command）。
4. 文件夹内会生成 MilkFrogCursor.dmg。
5. 打开 DMG，将 Milk Frog Cursor.app 拖到 Applications。

首次打开
由于这是未签名的个人小工具，macOS 可能提示无法验证开发者。可在 Finder 中按住 Control 点击 App，选择“打开”，再确认打开。不要在不信任的来源运行软件。

退出
点击菜单栏的 🐸 图标，选择“退出奶蛙鼠标”。

说明
本项目在 Linux 制作环境中提供源码和构建脚本；真正的 macOS .app 可执行文件与 DMG 必须在 Mac 上编译/生成。本程序以 60Hz 轮询鼠标位置，覆盖全桌面空间；极少数全屏/受保护界面可能不显示悬浮奶蛙。


无需在本机安装 Xcode 的云端构建方式
1. 将 MilkFrogCursor 文件夹内的全部内容上传到一个 GitHub 仓库（仓库根目录应直接包含 main.swift、build.command 等文件）。
2. GitHub 会通过 macOS 云端构建环境自动编译并生成 DMG。
3. 打开仓库的 Actions 页面，进入 Build macOS DMG 工作流。
4. 构建成功后，在该次运行页面的 Artifacts 区域下载 MilkFrogCursor-dmg。
说明：此方式不需要在自己的 Mac 安装 Xcode 或 Command Line Tools，但需要 GitHub 账号。生成的应用未经过 Apple Developer ID 签名和公证，首次打开时可能需要在 Finder 中按住 Control 点击应用并选择“打开”。
