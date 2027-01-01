# SimCity (2013) 简体中文本地化补丁 v1.0.0

首个公开版本：原生 Locale 覆盖 + 社区术语审校 + 官方英文逐键校对。

> 仅支持 **SimCity (2013) 繁体中文（zh-tw）语言版本**。需要正版游戏。

## 内容

- 362 张原生 Locale 文本表 + 1 个本地化 CSS 覆盖，不替换官方 `Data.package`，不改 EXE，不装 DLL/加载器。
- 使用游戏自带字体链原生渲染；不包含第三方字体。
- 社区术语：市民、城市专精、精英超级巨塔、伟大工程、赌博/赌场、赌博部门、接驳公交总站、垃圾填埋场、商务部门、开采部门、危险物质、聚变反应堆、飞艇机库、航站楼、镇公所、社区大学、快乐度、未来之城等。
- 官方英文 `en-us/Data.package` 交叉校对：修正“交通局被写成游戏部门”“接驳公交总站被写成公交站”“垃圾填埋场被写成垃圾处理厂”“商务部门/开采部门”等多处硬误译与语序反译。
- 补译官方繁中本身未翻译的英文教程、目标、顾问、区域介绍条目 **616 条**。
- 362 张表、23,099 条文本；相对官方繁中变化 **17,927** 条；残留繁体、禁用错译、标签/占位符结构差异均为 **0**。

## 下载与安装

1. 关闭 SimCity 与启动器。
2. 下载 `SimCity-2013-Simplified-Chinese-v1.0.0.zip` 并**完整解压**。
3. 右键 `Install.cmd` → **以管理员身份运行**。
4. 安装器自动定位 `SimCityData\Locale\zh-tw`；找不到时按提示输入游戏目录。
5. 看到“安装成功”后，正常启动游戏。

卸载：右键 `Uninstall.cmd` → 以管理员身份运行。卸载只删除覆盖包，官方 `Data.package` 从未修改。

## 校验值

- 官方 `zh-tw/Data.package`（未修改）：`243B3FFC59A4D8ECA448B383C702A0C5618FD7F23A204805946F48D7AF8F2996`
- `000_SimpChinese.package`：1,380,173 字节，SHA-256 `4a3f1246cf741593fa757e442853cf69abdc82c247ca879ee9de2730dbb4aa19`
- Release 资产包括：完整 ZIP、独立 `000_SimpChinese.package`、`SHA256SUMS.txt`。

## 已知限制与声明

- 仅适配 `zh-tw` 语言版本；其他语言包哈希不匹配，安装器会拒绝。
- 调试、作弊、内部资源名、职员名单、品牌专名等官方未翻译条目保留英文。
- 翻译为玩家非官方项目，基于官方本地化素材并对照官方英文修订，不是 EA 官方译制；非商业、非官方，与 EA/Maxis 无关联。
- 本发布只做静态文本/文件级校验与安装器集成测试，**游戏内实际显示效果请在实机确认**；反馈请附游戏版本、截图与具体条目。

完整说明见仓库 [README](https://github.com/Faded-Yang/SimCity-2013-Simplified-Chinese#readme) 与 [翻译说明](https://github.com/Faded-Yang/SimCity-2013-Simplified-Chinese/blob/main/docs/TRANSLATION-NOTES.md)。
