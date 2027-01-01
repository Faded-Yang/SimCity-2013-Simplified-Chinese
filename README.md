# SimCity (2013) 简体中文本地化补丁

[![Release](https://img.shields.io/github/v/release/Faded-Yang/SimCity-2013-Simplified-Chinese)](https://github.com/Faded-Yang/SimCity-2013-Simplified-Chinese/releases)
![Platform](https://img.shields.io/badge/platform-Windows-lightgrey)
![Locale](https://img.shields.io/badge/game%20locale-zh--tw-blue)
![License](https://img.shields.io/badge/code-MIT-green)

非官方、非商业的《模拟城市》（SimCity, 2013）简体中文本地化补丁，面向已经拥有 **SimCity (2013) 繁体中文（zh-tw）语言版本**的玩家。

它不替换游戏的 `Data.package`，不改 EXE，不安装 DLL 或外部加载器，只放一个原生 Locale 覆盖包 `000_SimpChinese.package`，由游戏自己的渲染器和游戏自带字体显示简体中文。

> 当前版本：**v1.0.0**（2027-01-01）。只适配 zh-tw 语言版本；补丁安装器会校验官方 `Data.package` 的 SHA-256，不匹配时会拒绝安装。

## 下载与安装

1. 关闭 **SimCity 和启动器**（任务管理器里不应有 `SimCity` / `SCLauncher` 进程）。
2. 在 [Releases](https://github.com/Faded-Yang/SimCity-2013-Simplified-Chinese/releases/latest) 下载 `SimCity-2013-Simplified-Chinese-v1.0.0.zip` 并**完整解压**。
3. 右键 `Install.cmd`，选择 **以管理员身份运行**。
4. 安装器会自动寻找 `...\EA Games\SimCity\SimCityData\Locale\zh-tw\Data.package`；找不到时会提示输入游戏目录。
5. 安装器依次校验：
   - 官方 `Data.package` 是否为本补丁适配的版本；
   - 补丁包是否完整、SHA-256 是否匹配；
   - 写入后的覆盖包 SHA-256 是否匹配。
6. 看到“安装成功”后，通过正常方式启动游戏。

不需要改语言设置，也无需重新安装游戏。补丁放在 `SimCityData\Locale\zh-tw\` 下，游戏会优先读取它并覆盖同 TGI 的原版文本表与本地化 CSS。

### 手动安装（不推荐，仅备用）

把发布包里的 `000_SimpChinese.package` 复制到：

```text
<游戏安装目录>\SimCityData\Locale\zh-tw\000_SimpChinese.package
```

不需要备份或修改 `Data.package`——本补丁从不写入它。手动安装无法享受安装器的哈希校验。

### 卸载

右键 `Uninstall.cmd`，选择 **以管理员身份运行**。卸载器只会删除它自己写入的 `000_SimpChinese.package`，并先校验该文件的 SHA-256；官方 `Data.package` 从未被修改，删除覆盖包后游戏即恢复官方繁体中文。

也可以在游戏关闭时手动删除 `SimCityData\Locale\zh-tw\000_SimpChinese.package`。

## 这一版做了什么

### 1. 原生 Locale 覆盖，而不是外挂汉化

- 覆盖包包含 **362 张原生 Locale JSON 文本表**（`0x0A98EAF0 / 0x02FABF01`）和 **1 个本地化 CSS 覆盖**（`0x2C978DB6 / 0x02FABF01 / 0xD743498E`）。
- 表的 TGI、资源类型和键顺序与官方 `zh-tw/Data.package` 一致；`sc-locale-tool verify` 回读校验通过。
- 字体使用游戏自带链：`EAAGSimCityStdBk` → `Arial Unicode EA` → `EASimCityARHeiti2` → `sans-serif`。没有下载或打包第三方字体；粗体、斜体等样式由游戏原生 UI 渲染。
- 不覆盖 UI 脚本、贴图、音频、视频、EXE 或原版 `Data.package`。

### 2. 以官方繁中为底本，重建大陆简体用词

先做繁→简，再按“**系统 UI / 信息面板 / 建筑描述 / 顾问与状态文本 / 区域介绍**”分别审校，而不是做无脑全局替换。主要选择：

| 官方繁中/旧译 | 本补丁 | 说明 |
|---|---|---|
| 模擬市民 | 市民 | 任务、正文、对话统一 |
| 專業城市 / 專業化 | 专精城市 / 专精 | 贴吧、B 站及攻略常用“城市专精” |
| 菁英超級巨塔 | 精英超级巨塔 | 社区常用 |
| 偉大的工作 | 伟大工程 | 社区固定叫法 |
| 博弈 / 遊戲部門 | 赌博 / 赌博部门 | 专精、面板、部门用“赌博”；场所统一“赌场” |
| 融合反應爐 / 融合電力 | 聚变反应堆 / 聚变电力 | “反应堆”指楼层/技术，“聚变发电厂”指建筑；`Mr. Fusion` 保留“融合先生” |
| 磁浮列車 | 磁悬浮列车 | — |
| 全像 | 全息 | — |
| 維安樓層 | 安保楼层 | — |
| 警探聽（原文错字） | 刑警队 | — |
| 塞車 / 壅塞 / 運作中 | 堵车 / 拥堵 / 运行中 | — |
| 客運站（机场终端） | 航站楼 | 机场本身仍叫“市立机场” |
| 志工 / 仲介 / 帳單 / 河川 / 藥局 / 健檢 | 志愿者 / 中介 / 账单 / 河流 / 药房 / 体检 | — |
| 公車站（Shuttle Bus Depot） | 接驳公交总站 | 英文确认它是车库/场站，不是公交站牌 |
| 垃圾處理廠（Garbage Dump） | 垃圾填埋场 | 英文 Garbage Dump / Dump Zone → 垃圾填埋场 / 填埋区 |
| 商業部門（Commerce Division） | 商务部门 | — |
| 採礦部門（Extraction Division） | 开采部门 | 与泛指的“采矿”区分 |
| 核生化應變 / 生化大火 | 危险物质 / 危险物质火灾 | HazMat 统一 |
| 飛船停放棚 / 飛船 | 飞艇机库 / 飞艇 | Airship 是飞艇，不是宇宙飞船 |
| 集貨地 / 水槽 / 社區會堂 | 存储区 / 储罐 / 镇公所 | 按大陆游戏语境与英文含义校订 |

保留的社区惯用词：**镇公所**（区别于升级后的“市政厅”）、**社区大学**、**快乐度**、**路面电车**、**渡轮**、**市立机场**、**伟大工程**、**超级巨塔**、**未来之城**。品牌名 `Omega / OmegaCo / ControlNet` 保留英文，与游戏 Logo 和界面资源一致。

### 3. 用官方英文包逐键交叉校对

我们没有只看中文语感，而是下载了官方英文 `en-us/Data.package` 作为第二原文，按 `(table, key)` 对齐：

- 共同表：356 张；共同显示键：22,719 个。
- 用英文原文确认并修正了官方繁中里继承下来的硬误译，例如：
  - `Department of Transportation` 被繁中误写成“遊戲部門” → 改为“交通局”；
  - `Shuttle Bus Depot` 被写成“公車站” → 改为“接驳公交总站”，并区分 `Shuttle Bus Lot`（公交停车场）与 `Bus Stop`（公交站牌）；
  - `Garbage Dump` 被写成“垃圾處理廠” → 改为“垃圾填埋场”，`Dump Zone` → “填埋区”；
  - `Commerce Division` 被写成“商業部門”且部分句子语序颠倒 → “商务部门”，并修正“在商业部门增加金属总部”这类反译；
  - `Extraction Division` → “开采部门”，重写被繁中译坏的“也项目取得加大的…”段落；
  - `Community College` 的一处“社区学院” → “社区大学”；
  - `HazMat` 的“核生化/生化大火” → “危险物质/危险物质火灾”；
  - `Fusion Reactor Level / fusion power` 的“核反应堆/融合电力” → “聚变反应堆/聚变电力”；
  - `Delivering plastic` 被译成“运送处理器” → “运送塑料”；
  - 把 `dumps their waste in a field` 误译成“倒进垃圾处理厂” → “倒进田地里”；
  - `Passenger Train Station` 被写成“货运火车站” → “客运火车站”；
  - `Approval Rating` 的“批准率” → “支持率”；
  - “Plop a Large Fire Station” 的“消防部门” → “大型消防局”；
  - 地区动态里把 Space Center / Solar Farm 搞反的“伟大工作”公告 → 逐一按英文改正为“太空中心 / 太阳能发电厂…伟大工程”。

完整对照与修订说明见 [docs/TRANSLATION-NOTES.md](docs/TRANSLATION-NOTES.md)。

### 4. 补齐官方繁中本身没有翻译的英文条目

官方 `zh-tw` 包里有若干教程、目标、顾问和区域介绍表**本身就保留了英文**（不是繁转简造成的）。本版根据官方英文原文补译了其中用户可见的条目：

- 共补译 **616 条**：教程/目标提示（`0xddf95134`）249 条，新手教程/顾问（`0xb7b7acea`）96 条；目标/里程碑（`0xe633f6cc`）88 条，专精任务步骤（`0xc115d8e5`）37 条，城市事件/消防提示（`0xad0261e3`）34 条；未来之城教程（`0xa78acdde`）45 条，部分区域介绍与地名（`0x2c1d9bde`）66 条，学生行为（`0xf772907f`）1 条。（合计 345+159+112=616）

调试、作弊、资源路径/内部名、职员名单、品牌专名等不面向玩家的条目有意保留英文，不纳入翻译范围。

### 5. 质量校验

- 362 张表、23,099 条显示文本；相对官方繁中，17,927 条发生变化。
- 残留繁体字：**0**；禁用旧译/错误译法：**0**；HTML 标签/占位符与官方来源结构差异：**0**。
- `sc-locale-tool verify`：362 张源表 + 1 个 CSS 覆盖；资源顺序与键顺序一致。
- 安装器已在模拟游戏目录中做过安装 → 重复安装 → 卸载 → 重复卸载的集成测试。
- **实机画面效果请在游戏内确认**；本仓库的发布流程只验证文件级与静态文本质量，没有在 CI 里启动游戏。

## 为什么没有直接套用现有汉化补丁？

这也是项目开始时认真调研过的问题。结论是：现有简体包要么来源/版本不可验证，要么质量不适合“原生性”目标，所以只把公开补丁作为工程参考，**没有复制其中的中文译文**：

- **2021 年贴吧/B 站流出的“幸福别丢了”简体包**（`999_Language_zh_cn.package` + `000_Font_TsangerJinKai04.package` + `000_Logo_CN.package`）：作者自述只是把官方繁中解包后繁→简并补字体；仅通过百度网盘分享，公开页面没有可校验的 manifest/SHA，自动化环境也无法可靠取得内容做逐条比对。
- **2013 年 3DM 汉化 v1.0**：发布时间很早，社区反馈有机翻、字幕对不上等问题，不适合作为现代重制版的底本。
- **离线整合包内置的 `3DM_* / Ali213_* / LMAO_*` 等字体/文本包**：通常没有可独立验证的作者发布记录与校验值，部分还会覆盖 UI 脚本。
- **NinoNeoxus/SimCity-2013（2026，印尼语机翻补丁）**：是很好的“补丁 + 校验 + 安装器”工程形态参考，但其文本是印尼语机器翻译，不能提供中文参照；它反而促使我们去验证官方英文包的 SHA，最终找到可用的 `en-us/Data.package`。
- **bwproject/SimCity_RUS**：从中取得的是官方 `en-us/Data.package`（与公开补丁记录哈希一致），仅用于英文原文校订；没有使用其俄文补丁文本。

因此最终路线是：**官方繁中为底本 + 官方英文逐键对拍 + 玩家社区术语 + 游戏原生字体和 Locale 机制**。既避免了无来源第三方译文的版权/版本问题，也能修掉官方繁中自己的误译。

## 已知限制

- 仅支持 **zh-tw（繁体中文）语言版本**的 SimCity (2013)。其他语言（en-us、ru-ru 等）的 `Data.package` 哈希不同，安装器会拒绝。
- 补丁以官方 zh-tw 资源为底本；EA 若发布修改语言表的游戏更新，哈希校验会失败，需要维护者重新适配。
- 游戏内少量调试、作弊、内部资源名与职员名单保留英文；这部分不影响正常游玩文本。
- 翻译由脚本规则、官方原文对照与辅助审校流程完成，不是 EA 官方译制，也不等同于专业人工本地化；不同玩家对“社区术语”的偏好可能存在差异，欢迎在 Issues 反馈具体条目与场景。
- 在部分分辨率/DPI 下可能有个别长文本排版或换行问题；这属于游戏原生 UI 限制，反馈时请附截图与语言环境。

## 文件与校验

发布包 `SimCity-2013-Simplified-Chinese-v1.0.0.zip` 包含：

```text
000_SimpChinese.package   原生 Locale 覆盖包
Install.cmd               一键安装入口（右键以管理员身份运行）
Uninstall.cmd             一键卸载入口
PatchTool.ps1             安装/卸载逻辑（校验哈希、备份旧覆盖包）
patch-info.json           版本与哈希元数据
README.md / LICENSE / CHANGELOG.md
TRANSLATION-NOTES.md      翻译与英文校对说明
```

当前版本校验值：

| 文件 | 字节数 | SHA-256 |
|---|---:|---|
| `000_SimpChinese.package` | 1,380,173 | `4a3f1246cf741593fa757e442853cf69abdc82c247ca879ee9de2730dbb4aa19` |
| 官方 `zh-tw/Data.package`（未修改） | 91,667,606 | `243B3FFC59A4D8ECA448B383C702A0C5618FD7F23A204805946F48D7AF8F2996` |

Release 还单独附带 `000_SimpChinese.package`、`SHA256SUMS.txt` 与可复现构建工作流（[.github/workflows/release.yml](.github/workflows/release.yml)）。源码中的 `payload/` 保存的是上述覆盖包的 base64 分片，由 GitHub Actions 解码、校验、打 ZIP 并发布 Release；不是原版游戏文件。

## 许可与声明

- 安装脚本、构建/校验脚本的代码采用 **MIT License**，见 [LICENSE](LICENSE)。
- 本项目**不包含**游戏的 `Data.package`、EXE、贴图、音频、视频等原始资源，也不要求你绕过任何平台验证。
- 补丁中的中文文本基于 SimCity (2013) 官方本地化素材转换、修订而来；SimCity、Maxis、EA 及相关名称/商标归其权利人所有。
- 本项目是非官方、非商业的玩家本地化项目，与 Electronic Arts / Maxis 无关联，也未获其背书。
- 若权利人认为本补丁的发布方式不妥，可通过仓库 Issue 联系，我会配合调整或下架。

## 参考与致谢

- [NinoNeoxus/SimCity-2013](https://github.com/NinoNeoxus/SimCity-2013)：印尼语本地化补丁的安装器校验/备份/还原工程形态参考，以及官方英文包哈希的交叉确认。
- [bwproject/SimCity_RUS](https://github.com/bwproject/SimCity_RUS)：提供可核验的官方 `en-us/Data.package` 用于英文原文校对（未使用其俄文译文）。
- [Faded-Yang/RoadRash-30th-Anniversary-Localization](https://github.com/Faded-Yang/RoadRash-30th-Anniversary-Localization)：本仓库发布流程和安装器 UX 的自家参考模板。
- 百度贴吧、B 站、游民星空、Ali213、游侠网等社区攻略中整理/使用的“城市专精、精英超级巨塔、赌博总部、接驳公交、游民、快乐度”等玩家惯用说法。
- 所有提出术语建议、实机试用和反馈的 SimCity 玩家。
