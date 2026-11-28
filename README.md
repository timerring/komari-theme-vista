# Vista · Komari 监控主题

Vista 是从 [Horizon](https://github.com/Dowsion-dev/Komari-Theme-Horizon) fork 并独立维护的 Komari 主题。感谢 Dowsion 和 Horizon 的贡献者提供原始主题、监控视图和设置界面。Vista 从 Horizon 1.10.0 起步，加入了按供应商管理图标的功能，并调整了节点卡片的布局。

## 首页与节点卡片

首页顶部可以按供应商分组和机房地区筛选节点。每张卡片左上角显示节点名称与在线状态，右上角显示供应商图标和分组名。标准卡片和小卡片共用这一布局。节点离线时，卡片会显示离线提示。

卡片展示 CPU、内存、硬盘、负载、实时收发速率和周期流量。点开节点可以查看历史曲线，以及已配置的延迟和丢包记录。主题支持中英文、浅色和深色模式。

<details>
<summary>查看 Horizon 原版布局参考图</summary>

![Horizon 原版节点总览](preview.png)

</details>

## 安装

1. 从 [Vista Releases](https://github.com/timerring/komari-theme-vista/releases/latest) 下载发行包，文件名为 `komari-theme-vista-v<版本>.zip`。
2. 在 Komari 后台打开 **主题管理**，上传 ZIP，选择并启用 **Vista**。
3. 登录后打开公开首页，点击右上角齿轮进入主题设置，也可以直接访问站点的 `/?view=theme-manage`。

Vista 的主题标识为 `vista`，可以与 Horizon 并存。若要沿用 Horizon 的配置，先在原主题的 **10 高级** 导出设置 JSON，再切换到 Vista，在同一位置导入并保存。使用 timerring 版 Horizon 时，导出的设置也包含已上传的分组图标。

## 设置供应商图标

1. 在 Komari 后台打开 **Server List**，编辑节点信息，在 **Group** 填写供应商名称，例如 `LowEnd Cloud`。同一家供应商的节点使用相同的分组名。
2. 在 Vista 主题设置中打开 **04 首页 → 分组图标与排序**，找到该分组。点地球按钮，输入供应商官网并点 **获取预览**。确认图案后点 **使用此图标**，再点 **保存设置**。也可以点图片按钮手动上传 PNG、JPEG 或 WebP。
3. 返回首页。分组筛选按钮和该组的节点卡片会显示同一个图标。需要调整展示时，可以在原位置替换或移除图片，或调整分组顺序。

查询由管理员浏览器向 Icon Horse 发送官网域名，预览失败时可以手动上传。保存后访客直接从主题配置读取图标。

每张原图最大 2 MB。浏览器会把它等比缩放到 32 × 32 的 PNG，随 Komari 主题设置保存。Vista 自带 LowEnd Cloud 图标，其他分组可以直接用名称展示。

## 本地预览与打包

在仓库根目录运行以下命令，使用模拟节点和管理员视图预览主题。

```sh
ADMIN=1 node tools/mock.js "$PWD/dist" 8787
```

打开 `http://localhost:8787` 查看首页，打开 `http://localhost:8787/?view=theme-manage` 测试图标上传与保存。模拟服务的数据仅用于本地预览。

```sh
bash tools/package.sh
```

脚本在仓库根目录生成可上传到 Komari 的 ZIP。发行版和后续更新均发布到本仓库的 [Releases](https://github.com/timerring/komari-theme-vista/releases)。

## 许可与素材

本项目沿用 [MIT 许可证](LICENSE)，保留原作者的版权声明。图标、国旗和字体的来源见[第三方素材说明](THIRD_PARTY_NOTICES.md)。
