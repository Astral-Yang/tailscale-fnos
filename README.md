# tailscale-fnos
1. 说明
- 适配: Tailcale for fnOS UI
- fnOS 包版本: 2.0.2
- Tailscale 内核版本: 1.104.7（[官方 Linux amd64 静态包](https://pkgs.tailscale.com/stable/tailscale_1.104.7_amd64.tgz)）
- 日期: 2026-03-11
- 描述: 基于官方tailscale/tailscaled文件打包和设计UI适配飞牛fnOS上运行

2. UI功能:
- 概述：展示运行状态信息，实时流量图
- 连接：支持apikey和web认证登陆，设备名、子路由和出口节点设置
- 设备：
   1. 设备列表：可显示每个peer详细连接信息，总使用流量，且可选择某个peer作为出口节点
   2. 网络拓扑：节点连接关系可视化，支持拖拽
   3. ping测试：长ping节点测试，原味复刻官方移动端app功能
- 设置：
   1. Login server 自定义（兼容Headscale）
   2. 高级设置：DNS、shields up模式设置
   3. Log日志查看

<div style="display: flex; justify-content: space-around;">
  <img src="images/1.jpg" alt="连接页面" width="300" />
  <img src="images/2.jpg" alt="Login server自定义" width="300" />
</div>
<div style="display: flex; justify-content: space-around;">
  <img src="images/3.png" alt="实时流量" width="300" />
  <img src="images/5.jpg" alt="设备管理" width="300" />
</div>
<img src="images/4.jpg" alt="ping测试" width="300" />

## 打包

安装 [飞牛官方 fnpack](https://developer.fnnas.com/docs/cli/fnpack/) 后，在仓库根目录运行 `./build.sh`。也可以用 `FNPACK_BIN=/path/to/fnpack ./build.sh` 指定工具路径。

脚本会下载并校验固定版本的 Tailscale Linux amd64 静态包，在临时目录替换 `tailscale/app/server/` 的占位文件。未签名的 x86 调试包输出到 `dist/`，当前文件名为 `tailscale-2.0.2-x86.fpk`。

## GitHub Actions 和 Release

只有推送版本标签才会触发 Actions。签名可选。在仓库的 **Settings → Secrets and variables → Actions** 中同时配置 `FNOS_SIGNING_KEY`（飞牛开发者私钥）和 `FNOS_SIGNING_CERT`（飞牛开发者证书）时生成签名包。缺少任一项时生成未签名包。

推送与 `tailscale/manifest` 版本一致的标签后，Actions 会将生成的 `.fpk` 附到 GitHub Release。例如，应用版本 `2.0.2` 对应标签 `v2.0.2`。

```bash
git tag v2.0.2
git push origin v2.0.2
```
