# SimCity (2013) 简体中文本地化补丁

<div align="center">
  <img alt="Tests: static QA + installer integration" src="https://img.shields.io/badge/Tests-static%20QA%20%2B%20installer%20integration-lightgrey">
  <img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-green">
  <img alt="Version: v1.0.0" src="https://img.shields.io/badge/version-v1.0.0-blue">
  <img alt="Language: zh-CN" src="https://img.shields.io/badge/language-zh--CN-blue">
  <img alt="Platform: Windows" src="https://img.shields.io/badge/platform-Windows-lightgrey">
</div>

> 非官方、非商业的《模拟城市》（SimCity, 2013）简体中文本地化补丁，面向已经拥有 **SimCity (2013) 繁体中文（zh-tw）语言版本**的玩家。

> [!IMPORTANT]
> 当前版本 **v1.0.0**（2027-01-01），仅适配 `zh-tw` 语言版本。安装器会校验官方 `Data.package` 的 SHA-256，不匹配时会拒绝安装；开始前请先确认游戏语言版本，并关闭游戏与启动器。

## 目录

- [简介](#简介)
- [特性与实现](#特性与实现)
  - [原生 Locale 覆盖，而不是外挂汉化](#原生-locale-覆盖而不是外挂汉化)
  - [以官方繁中为底本，重建大陆简体用词](#以官方繁中为底本重建大陆简体用词)
  - [用官方英文包逐键交叉校对](#用官方英文包逐键交叉校对)
  - [补齐官方繁中本身没有翻译的英文条目](#补齐官方繁中本身没有翻译的英文条目)
- [安装与卸载](#安装与卸载)
- [使用说明](#使用说明)
- [API 与配置参考](#api-与配置参考)
- [翻译与质量校验](#翻译与质量校验)
- [已知限制](#已知限制)
- [贡献指南](#贡献指南)
- [许可证与声明](#许可证与声明)
- [致谢](#致谢)

## 简介

《模拟城市》（SimCity, 2013）的官方中文本地化只提供繁体中文（`zh-tw`）。本项目在**不替换游戏 `Data.package`、不改 EXE、不安装 DLL 或外部加载器**的前提下，只放一个原生 Locale 覆盖包 `000_SimpChinese.package`，由游戏自己的渲染器和游戏自带字体显示简体中文。

补丁以官方繁中文本为底本，结合官方英文原文逐键校对和玩家社区术语审校，重新生成 362 张原生 Locale 文本表和 1 个本地化 CSS 覆盖。没有下载或打包第三方字体；不需要修改游戏语言设置，也无需重新安装游戏。

- **原生性**：沿用游戏的 Locale 资源机制、TGI 布局与字体链，不注入、不 Hook、不接管渲染。
- **可校验**：安装前校验官方 `Data.package` 与补丁包 SHA-256，安装后回读校验，并复查官方 `Data.package` 未被改动。
- **可回滚**：覆盖包写在 `SimCityData\Locale\zh-tw\` 下；卸载只删除本补丁写入的覆盖包，游戏即恢复官方繁体中文。
- **非官方**：与 Electronic Arts / Maxis 无关联，也未获其背书；详见[许可证与声明](#许可证与声明)。

> [!NOTE]
> 本项目是玩家非官方本地化，不是 EA 官方译制，也不等同于专业人工本地化。翻译由脚本规则、官方原文对照与辅助审校流程完成；不同玩家对“社区术语”的偏好可能存在差异，欢迎在 Issues 反馈具体条目与场景。

## 特性与实现

### 原生 Locale 覆盖，而不是外挂汉化

- 覆盖包包含 **362 张原生 Locale JSON 文本表**（`0x0A98EAF0 / 0x02FABF01`）和 **1 个本地化 CSS 覆盖**（`0x2C978DB6 / 0x02FABF01 / 0xD743498E`）。
- 表的 TGI、资源类型和键顺序与官方 `zh-tw/Data.package` 一致；按项目 QA 记录，`sc-locale-tool verify` 回读校验通过。
- 字体使用游戏自带链：`EAAGSimCityStdBk` → `Arial Unicode EA` → `EASimCityARHeiti2` → `sans-serif`。没有下载或打包第三方字体；粗体、斜体等样式由游戏原生 UI 渲染。
- 不覆盖 UI 脚本、贴图、音频、视频、EXE 或原版 `Data.package`。

> [!NOTE]
> 资源类型计数已按当前 `payload/` 独立复核：解码后的覆盖包中出现 `0x0A98EAF0` 共 362 次、`0x2C978DB6` 共 1 次，与“362 张文本表 + 1 个 CSS 覆盖”一致。

### 以官方繁中为底本，重建大陆简体用词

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

### 用官方英文包逐键交叉校对

项目没有只看中文语感，而是下载了官方英文 `en-us/Data.package` 作为第二原文，按 `(table, key)` 对齐：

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

### 补齐官方繁中本身没有翻译的英文条目

官方 `zh-tw` 包里有若干教程、目标、顾问和区域介绍表**本身就保留了英文**（不是繁转简造成的）。本版根据官方英文原文补译了其中用户可见的条目：

- 共补译 **616 条**：教程/目标提示（`0xddf95134`）249 条，新手教程/顾问（`0xb7b7acea`）96 条；目标/里程碑（`0xe633f6cc`）88 条，专精任务步骤（`0xc115d8e5`）37 条，城市事件/消防提示（`0xad0261e3`）34 条；未来之城教程（`0xa78acdde`）45 条，部分区域介绍与地名（`0x2c1d9bde`）66 条，学生行为（`0xf772907f`）1 条。按表分组合计为 345 + 159 + 112 = 616 条。

调试、作弊、资源路径/内部名、职员名单、品牌专名等不面向玩家的条目有意保留英文，不纳入翻译范围。

## 安装与卸载

> [!WARNING]
> 请只从本仓库 [Releases](https://github.com/Faded-Yang/SimCity-2013-Simplified-Chinese/releases/latest) 下载发布包，并**完整解压**后再运行安装器。手动替换覆盖包会跳过全部哈希校验，不推荐作为常规安装方式。

1. 关闭 **SimCity 和启动器**（任务管理器里不应有 `SimCity` / `SCLauncher` 进程）。
2. 在 [Releases](https://github.com/Faded-Yang/SimCity-2013-Simplified-Chinese/releases/latest) 下载 `SimCity-2013-Simplified-Chinese-v1.0.0.zip` 并**完整解压**。
3. 右键 `Install.cmd`，选择 **以管理员身份运行**。
4. 安装器会自动寻找 `...\EA Games\SimCity\SimCityData\Locale\zh-tw\Data.package`；找不到时会提示输入游戏目录。
5. 安装器依次校验：
   - 官方 `Data.package` 是否为本补丁适配的版本；
   - 补丁包是否完整、SHA-256 是否匹配；
   - 写入后的覆盖包 SHA-256 是否匹配，并复查官方 `Data.package` 未被改动。
6. 看到“安装成功”后，通过正常方式启动游戏（保持 `zh-tw` 语言）。

不需要改语言设置，也无需重新安装游戏。补丁放在 `SimCityData\Locale\zh-tw\` 下，游戏会优先读取它并覆盖同 TGI 的原版文本表与本地化 CSS。

<details>
<summary>手动安装（备用，不推荐）</summary>

把发布包里的 `000_SimpChinese.package` 复制到：

```text
<游戏安装目录>\SimCityData\Locale\zh-tw\000_SimpChinese.package
```

不需要备份或修改 `Data.package`——本补丁从不写入它。手动安装无法享受安装器的哈希校验。

</details>

<details>
<summary>从源码重建补丁包与发布包（维护者）</summary>

仓库中的 `payload/` 保存的是 base64 分片的覆盖包，**不是原版游戏文件**，也不能直接当成 `.package` 使用。发布工作流在 `ubuntu-latest` 上按以下方式拼接、解码并校验：

```bash
cat payload/000_SimpChinese.package.b64.part-* | tr -d '\r\n' | base64 -d > 000_SimpChinese.package
```

随后比对解码结果的字节数（1,380,173）与 SHA-256（`4a3f1246cf741593fa757e442853cf69abdc82c247ca879ee9de2730dbb4aa19`），再与 `installer/` 下的 `Install.cmd`、`Uninstall.cmd`、`PatchTool.ps1`、`patch-info.json` 以及文档一起打包为 Release ZIP。完整步骤见 [.github/workflows/release.yml](.github/workflows/release.yml)。

</details>

### 卸载

右键 `Uninstall.cmd`，选择 **以管理员身份运行**。卸载器只会删除它自己写入的 `000_SimpChinese.package`，并先校验该文件的 SHA-256；官方 `Data.package` 从未被修改，删除覆盖包后游戏即恢复官方繁体中文。

也可以在游戏关闭时手动删除 `SimCityData\Locale\zh-tw\000_SimpChinese.package`。

> [!NOTE]
> 若官方 `Data.package` 的 SHA-256 已与补丁适配版本不一致，卸载器只给出警告，仍会校验并删除本补丁的覆盖包；若现有 `000_SimpChinese.package` 不是当前版本（哈希不符），卸载器会停止以避免误删其他文件，此时确认后可手动删除该覆盖包。

## 使用说明

安装成功后无需修改游戏语言设置：覆盖包位于 `SimCityData\Locale\zh-tw\`，游戏会优先读取它并覆盖同 TGI 的原版文本表与本地化 CSS。启动游戏后，界面、提示、建筑描述、顾问与区域介绍等应显示为简体中文。

| 场景 | 安装器行为 |
|---|---|
| 再次运行 `Install.cmd`，且已安装相同版本 | 哈希一致时提示“已安装相同版本的简体中文补丁，无需重复安装”，不做改动 |
| 已安装旧版覆盖包 | 旧包先备份为 `000_SimpChinese.package.bak-<yyyyMMdd-HHmmss>`，再写入新版 |
| 游戏或启动器仍在运行 | 检测到 `SimCity` / `SCLauncher` 进程后立即中止并提示退出 |
| 官方 `Data.package` 哈希不匹配 | 安装中止并打印实际/期望哈希；卸载仅警告后继续处理本补丁覆盖包 |
| 缺少 `patch-info.json` 或补丁文件 | 提示重新完整解压；不会写入目标目录 |

### 常见问题排查

| 现象 / 提示 | 可能原因 | 处理建议 |
|---|---|---|
| “补丁文件校验失败：文件可能损坏或下载不完整” | ZIP 下载不完整、解压不完整或文件被改动 | 重新下载 Release ZIP 并完整解压，不要只复制单个文件 |
| “官方 Data.package 的 SHA-256 与本补丁适配的版本不一致” | 游戏不是 `zh-tw` 版本，或文件被更新/修改 | 确认游戏为繁体中文语言版本；用平台校验游戏完整性后再试 |
| 卸载提示“现有的 `000_SimpChinese.package` 并非本补丁当前版本” | 该文件不是当前补丁写入的，或已被替换 | 确认文件来源后手动删除；不要删除 `Data.package` |
| 安装成功但游戏内仍是繁体/英文 | 未保持 `zh-tw` 语言、启动器未完全退出，或覆盖包被移除 | 确认目标目录中 `000_SimpChinese.package` 存在且哈希正确，重启游戏 |
| 个别长文本排版/换行异常 | 游戏原生 UI 在特定分辨率/DPI 下的限制 | 反馈时附截图、分辨率、DPI 与系统语言环境 |

## API 与配置参考

本项目没有传统编程库 API；这里的“接口”指安装器命令行、清单文件、资源布局与发布/重建流程。

### 安装器命令行

| 入口 / 参数 | 作用 | 说明 |
|---|---|---|
| `Install.cmd` | 安装 | 等价于 `PatchTool.ps1 -Action install`；转发额外参数；结束后暂停并返回退出码 |
| `Uninstall.cmd` | 卸载 | 等价于 `PatchTool.ps1 -Action uninstall`；结束后暂停并返回退出码 |
| `PatchTool.ps1 -Action install` | 安装（默认） | 需要管理员权限；脚本自身会检查当前进程是否具备管理员角色 |
| `PatchTool.ps1 -Action uninstall` | 卸载 | 只处理 `000_SimpChinese.package`，不删除官方 `Data.package` |
| `PatchTool.ps1 ... -GameDir "<游戏根目录>"` | 显式指定游戏目录 | 目录需存在且包含 `SimCityData\Locale\zh-tw\Data.package`；省略时自动探测，失败后交互输入 |

- **退出码**：`0` 成功（包括“已安装相同版本”“无需卸载”等幂等路径），`1` 失败（缺少管理员权限、游戏运行中、目录/哈希/文件校验失败等）。`Install.cmd` / `Uninstall.cmd` 会把退出码原样返回。
- **文件位置**：发布 ZIP 根目录包含 `Install.cmd`、`Uninstall.cmd`、`PatchTool.ps1`、`patch-info.json` 与 `000_SimpChinese.package`；本仓库源码中对应文件位于 `installer/`。`PatchTool.ps1` 必须与 `patch-info.json`、覆盖包同目录，不能只复制单个文件。
- **自动探测顺序**：`%ProgramFiles%\EA Games\SimCity`、`%ProgramFiles(x86)%\EA Games\SimCity`、`C:\Program Files\EA Games\SimCity`、脚本所在目录，以及注册表卸载项中 `DisplayName` 匹配 `SimCity` 的 `InstallLocation`。任一候选目录存在 `SimCityData\Locale\zh-tw\Data.package` 即采用；全部失败后提示手动输入（也可用 `-GameDir` 跳过探测）。
- **运行环境**：Windows + Windows PowerShell；安装目录通常位于 `Program Files`，因此需要管理员权限。

### 安装/卸载校验流程

| 阶段 | 校验与动作 |
|---|---|
| 前置检查 | 管理员权限；`patch-info.json` 存在；`SimCity` / `SCLauncher` 未运行；目标目录含 `Data.package` |
| 安装前 | 官方 `Data.package` SHA-256 == `original_sha256`；补丁文件存在且 SHA-256 == `package_sha256` |
| 写入 | 同版本覆盖包直接返回；旧版覆盖包备份为 `.bak-<时间戳>`；先复制到 `.tmp-<GUID>` 并校验，再原子替换或移动 |
| 安装后 | 回读覆盖包 SHA-256；复查官方 `Data.package` SHA-256 未变化 |
| 卸载 | 官方 `Data.package` 不符仅警告；覆盖包不存在则成功返回；存在时 SHA-256 必须等于当前 `package_sha256`，否则中止；删除后确认文件不存在 |

### `installer/patch-info.json`

安装器只读取 `original_sha256`、`package_sha256`、`package_filename` 三项作为校验/写入依据；其余字段是版本与 QA 元数据。

| 字段 | 类型 | 当前值 / 含义 |
|---|---|---|
| `name` | string | `SimCity 2013 Simplified Chinese`，补丁显示名 |
| `version` | string | `1.0.0` |
| `locale` | string | `zh-tw`，目标语言目录名 |
| `original_sha256` | string | 官方 `zh-tw/Data.package` 的 SHA-256 |
| `original_bytes` | number | 官方 `Data.package` 字节数：91,667,606 |
| `package_filename` | string | `000_SimpChinese.package` |
| `package_sha256` | string | 覆盖包 SHA-256 |
| `package_bytes` | number | 覆盖包字节数：1,380,173 |
| `install_dir_relative` | string | `SimCityData\Locale\zh-tw` |
| `tables` | number | 文本表数量：362 |
| `strings` | number | 显示文本条数：23,099 |
| `changed` | number | 相对官方繁中变化条数：17,927 |
| `extra_translation_rows` | number | 补写官方繁中未翻译英文的条数：616 |

### `payload/manifest.json` 与重建

`payload/manifest.json` 描述 4 个 base64 分片。按文件名排序后拼接，去除空白，再进行 base64 解码，即得到 `000_SimpChinese.package`。

| 字段 | 说明 |
|---|---|
| `package_filename` | 解码后的文件名 `000_SimpChinese.package` |
| `package_bytes` | 解码后字节数 1,380,173 |
| `package_sha256` | 解码后整包的 SHA-256 |
| `encoding` | 解码方式：按文件名排序拼接，去除空白，base64 解码 |
| `parts[]` | 分片列表：`name`、`chars`（去除空白后的 base64 字符数，460,058）、`sha256` |
| `parts[].sha256` | 去除空白后的 base64 文本的 SHA-256（已实测与清单一致；不是原始分片文件的字节哈希——原始文件末尾带换行） |

### 资源类型

| TGI 类型 / 组 / 实例 | 数量 | 作用 |
|---|---:|---|
| `0x0A98EAF0` / `0x02FABF01` / 按原包 | 362 | 原生 Locale JSON 文本表 |
| `0x2C978DB6` / `0x02FABF01` / `0xD743498E` | 1 | 本地化 CSS 覆盖 |

### 发布资产与工作流

| 项目 | 说明 |
|---|---|
| Release ZIP | `SimCity-2013-Simplified-Chinese-v1.0.0.zip`；按工作流，解压后根目录包含 `000_SimpChinese.package`、`Install.cmd`、`Uninstall.cmd`、`PatchTool.ps1`、`patch-info.json`、`README.md`、`LICENSE`、`CHANGELOG.md`、`TRANSLATION-NOTES.md` |
| 独立覆盖包 | `000_SimpChinese.package` |
| 校验清单 | `SHA256SUMS.txt`：覆盖包与 ZIP 的 SHA-256 |
| 发布说明 | [docs/RELEASE-v1.0.0.md](docs/RELEASE-v1.0.0.md) |
| 工作流 | [.github/workflows/release.yml](.github/workflows/release.yml)：在 push `main` 的相关路径或 `workflow_dispatch` 时，解码/校验 `payload/` → 打包 ZIP → `gh release create/upload` 到 `v1.0.0`；**没有自动化测试任务** |

> [!NOTE]
> 本仓库是源码/构建仓库：`payload/` 只有覆盖包的 base64 分片，`installer/` 只有安装脚本与元数据；可直接使用的发布包由上述工作流生成并上传到 Releases。

## 翻译与质量校验

### 底本、对照文本与当前校验值

| 文件 | 字节数 | SHA-256 | 用途 / 是否随仓库分发 |
|---|---:|---|---|
| `000_SimpChinese.package` | 1,380,173 | `4a3f1246cf741593fa757e442853cf69abdc82c247ca879ee9de2730dbb4aa19` | 安装到 `SimCityData\Locale\zh-tw\` 的原生覆盖包；随 Release 资产/源码 `payload/` 分发 |
| 官方 `zh-tw/Data.package`（未修改） | 91,667,606 | `243B3FFC59A4D8ECA448B383C702A0C5618FD7F23A204805946F48D7AF8F2996` | 主底本；不随仓库分发 |
| 官方 `en-us/Data.package` | 91,718,296 | `e2b8e621324d9971b490fa0dfb1e06bdaed69272b9ac4cf78a51a4fb2d60f3ad` | 英文原文校对/补译；不随仓库分发；哈希与字节数据 [docs/TRANSLATION-NOTES.md](docs/TRANSLATION-NOTES.md) 记录 |

本文档整理时独立复核了 `payload/` 的解码结果：4 个分片去除空白后共 1,840,232 个 base64 字符，解码得到 1,380,173 字节，SHA-256 与 `payload/manifest.json`、`installer/patch-info.json` 完全一致；解码结果以 `DBPF` 开头，内含 362 个 `0x0A98EAF0` 资源项与 1 个 `0x2C978DB6` 资源项。

### QA 口径与结果

以下数字来自 [docs/TRANSLATION-NOTES.md](docs/TRANSLATION-NOTES.md)、[CHANGELOG.md](CHANGELOG.md) 与 [docs/RELEASE-v1.0.0.md](docs/RELEASE-v1.0.0.md) 的项目记录：

| 指标 | 结果 |
|---|---|
| 文本表 / CSS | 362 张源表 + 1 个 CSS 覆盖 |
| 显示文本 | 23,099 条 |
| 相对官方繁中变化 | 17,927 条 |
| 官方繁中未翻译、本版补译 | 616 条（8 张表） |
| 残留繁体字（OpenCC `t2s` 判定） | 0 |
| 禁用旧译/错译词 | 0 |
| HTML 标签 / 占位符 / 结构标记差异 | 0 |
| `sc-locale-tool verify` | 362 张源表 + 1 个 CSS；TGI/键顺序与 `zh-tw/Data.package` 一致 |
| 安装器集成测试 | 在模拟 `zh-tw` 目录上完成 安装 → 重复安装（幂等）→ 卸载 → 重复卸载，且 `Data.package` 始终未变 |
| 真实游戏内渲染 / 排版 | **未在 CI 中启动游戏**；需玩家实机确认 |

### 为什么没有直接套用现有汉化补丁

这也是项目开始时认真调研过的问题。结论是：现有简体包要么来源/版本不可验证，要么质量不适合“原生性”目标，所以只把公开补丁作为工程参考，**没有复制其中的中文译文**：

- **2021 年贴吧/B 站流出的“幸福别丢了”简体包**（`999_Language_zh_cn.package` + `000_Font_TsangerJinKai04.package` + `000_Logo_CN.package`）：作者自述只是把官方繁中解包后繁→简并补字体；仅通过百度网盘分享，公开页面没有可校验的 manifest/SHA，自动化环境也无法可靠取得内容做逐条比对。
- **2013 年 3DM 汉化 v1.0**：发布时间很早，社区反馈有机翻、字幕对不上等问题，不适合作为现代重制版的底本。
- **离线整合包内置的 `3DM_* / Ali213_* / LMAO_*` 等字体/文本包**：通常没有可独立验证的作者发布记录与校验值，部分还会覆盖 UI 脚本。
- **NinoNeoxus/SimCity-2013（2026，印尼语机翻补丁）**：是很好的“补丁 + 校验 + 安装器”工程形态参考，但其文本是印尼语机器翻译，不能提供中文参照；它反而促使项目去验证官方英文包的 SHA，最终找到可用的 `en-us/Data.package`。
- **bwproject/SimCity_RUS**：从中取得的是官方 `en-us/Data.package`（与公开补丁记录哈希一致），仅用于英文原文校订；没有使用其俄文补丁文本。

因此最终路线是：**官方繁中为底本 + 官方英文逐键对拍 + 玩家社区术语 + 游戏原生字体和 Locale 机制**。既避免了无来源第三方译文的版权/版本问题，也能修掉官方繁中自己的误译。

### 验证边界

> [!NOTE]
> 发布流程只验证文件级与静态文本质量，不会在 CI 中启动游戏；游戏内真实渲染、字体覆盖与排版需要玩家实机确认。`sc-locale-tool`、`scripts/localize.py`、`scripts/crosscheck_en.py`、`work/` 以及两份官方 `Data.package` 都不在本仓库中，因此 23,099 条文本、17,927 条变化、0 残留繁体等 QA 数字属于**项目文档记录**，未在本文档整理中重新生成或复跑；本文档独立复核的范围是 `payload/` 解码后的字节数、SHA-256 与资源类型计数。

## 已知限制

- 仅支持 **zh-tw（繁体中文）语言版本**的 SimCity (2013)。其他语言（`en-us`、`ru-ru` 等）的 `Data.package` 哈希不同，安装器会拒绝安装。
- 补丁以官方 `zh-tw` 资源为底本；EA 若发布修改语言表的游戏更新，哈希校验会失败，需要维护者重新适配。
- 游戏内少量调试、作弊、内部资源名与职员名单保留英文；这部分不影响正常游玩文本。
- 翻译由脚本规则、官方原文对照与辅助审校流程完成，不是 EA 官方译制，也不等同于专业人工本地化；不同玩家对“社区术语”的偏好可能存在差异，欢迎在 Issues 反馈具体条目与场景。
- 在部分分辨率/DPI 下可能有个别长文本排版或换行问题；这属于游戏原生 UI 限制，反馈时请附截图与语言环境。
- 安装器需要 Windows、管理员权限与系统 PowerShell；手动安装会绕过哈希校验，不受推荐。
- 本项目没有在 CI 中启动游戏；实际显示效果以玩家实机验证为准。

## 贡献指南

欢迎通过 [Issues](https://github.com/Faded-Yang/SimCity-2013-Simplified-Chinese/issues) 反馈问题，或提交 Pull Request 改进安装器、构建流程与文档。

### 反馈翻译问题

请尽量附上以下信息，便于定位到具体资源：

- 出现问题的界面/建筑/任务或场景，以及截图；
- 游戏版本与语言版本（应为 `zh-tw`）、分辨率/DPI；
- 若能定位到表/键或资源类型（如 `0x0A98EAF0`），请一并注明；
- 当前文本、期望文本与理由（可对照官方英文原文或社区惯用词）。

> [!WARNING]
> 请勿在 Issue 或 PR 中上传游戏原始 `Data.package`、完整覆盖包、受版权保护的原始资源或任何账号凭证。

### 提交 Pull Request

- 修改安装器脚本（`installer/`）时，请同步更新 `docs/RELEASE-v1.0.0.md` / `CHANGELOG.md` 中受影响的行为说明；
- 若更新覆盖包内容，必须同步更新 `payload/manifest.json` 与 `installer/patch-info.json` 中的字节数、SHA-256 和分片清单，并确认发布工作流能通过解码校验；
- 翻译修订请记录到 `docs/TRANSLATION-NOTES.md`，保持“以官方英文/繁中为准”的校订依据，不要引入来源不明的第三方译文；
- 不要提交游戏原始资源、个人凭证或与本项目无关的大文件。

### 欢迎参与

- [ ] 补充不同分辨率/DPI 下的实机排版截图与反馈
- [ ] 复核有争议的社区术语，并补充英文/繁中对照依据到 `docs/TRANSLATION-NOTES.md`
- [ ] 若 EA 更新语言表，重新校验并适配 `zh-tw` 哈希
- [ ] 为安装器补充自动化集成测试（当前 CI 只有发布工作流）

## 许可证与声明

- 安装脚本、构建/校验脚本与文档采用 **MIT License**，见 [LICENSE](LICENSE)。MIT 许可仅适用于本仓库中的原创脚本与文档，不授予游戏、商标或原始游戏资源的任何权利。
- 本项目**不包含**游戏的 `Data.package`、EXE、贴图、音频、视频等原始资源，也不要求你绕过任何平台验证。
- 补丁中的中文文本基于 SimCity (2013) 官方本地化素材转换、修订而来；SimCity、Maxis、EA 及相关名称/商标归其权利人所有。
- 本项目是非官方、非商业的玩家本地化项目，与 Electronic Arts / Maxis 无关联，也未获其背书。
- 若权利人认为本补丁的发布方式不妥，可通过仓库 Issue 联系，项目会配合调整或下架。

## 致谢

- [NinoNeoxus/SimCity-2013](https://github.com/NinoNeoxus/SimCity-2013)：印尼语本地化补丁的安装器校验/备份/还原工程形态参考，以及官方英文包哈希的交叉确认。
- [bwproject/SimCity_RUS](https://github.com/bwproject/SimCity_RUS)：提供可核验的官方 `en-us/Data.package` 用于英文原文校对（未使用其俄文译文）。
- [Faded-Yang/RoadRash-30th-Anniversary-Localization](https://github.com/Faded-Yang/RoadRash-30th-Anniversary-Localization)：本仓库发布流程和安装器 UX 的自家参考模板。
- 百度贴吧、B 站、游民星空、Ali213、游侠网等社区攻略中整理/使用的“城市专精、精英超级巨塔、赌博总部、接驳公交、游民、快乐度”等玩家惯用说法。
- 所有提出术语建议、实机试用和反馈的 SimCity 玩家。
