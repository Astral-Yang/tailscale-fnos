# tailscale-fnos
1. 说明
- 适配: Tailcale for fnOS UI
- fnOS 包版本: 2.0.0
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



  
