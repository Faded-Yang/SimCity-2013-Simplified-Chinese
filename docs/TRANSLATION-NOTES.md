# 翻译与校对说明

本文记录 v1.0.0 的底本、术语取舍、官方英文交叉校对发现并修正的误译，以及 QA 口径，方便后续维护者复核或提交 Issue。

## 一、底本与对照文本

| 文本 | 用途 | 是否随补丁分发 |
|---|---|---|
| 游戏自带 `SimCityData\Locale\zh-tw\Data.package` | 主底本（官方繁体中文） | 否 |
| 官方 `en-us/Data.package` | 英文原文逐键交叉校对、补译官方繁中未翻译的英文行 | 否 |
| 本项目生成的 `000_SimpChinese.package` | 安装到 `SimCityData\Locale\zh-tw\` 的原生 Locale 覆盖包 | 是（仅在 Release 资产/源码 payload 中） |

校验信息：

- 官方 `zh-tw/Data.package`：91,667,606 字节，SHA-256 `243B3FFC59A4D8ECA448B383C702A0C5618FD7F23A204805946F48D7AF8F2996`。
- 官方 `en-us/Data.package`：91,718,296 字节，SHA-256 `e2b8e621324d9971b490fa0dfb1e06bdaed69272b9ac4cf78a51a4fb2d60f3ad`。该文件与 NinoNeoxus 印尼补丁记录的原始英文包 SHA-256 一致；从 `bwproject/SimCity_RUS` 的公开副本取得用于校订。
- 本地 `zh-tw` 表：362 张、23,099 条显示文本；`en-us` 表：356 张、22,739 条显示文本；共同表 356 张、共同键 22,719 个。
- 两个官方 `Data.package` 都**不在本仓库中**；仓库里的 Release 包只包含覆盖层 `000_SimpChinese.package`。

## 二、为什么没有直接使用现成中文补丁

1. **2021 年百度网盘的简体包**：作者自述是官方繁中解包 → 繁转简 + 补字体，只有网盘链接，没有可核验的发布记录/哈希；我们无法确认它覆盖哪些版本、是否改过别的资源，也无法用它做稳定复现。
2. **2013 年 3DM v1.0**：年代久远，社区反馈机翻/字幕错配问题多；作为“原生性”目标不合格。
3. **整合包内的 `3DM_* / Ali213_* / LMAO_*` 文件**：来源、版本与修改范围不明，部分会覆盖 UI 脚本，不能作为可靠底本。
4. **NinoNeoxus/SimCity-2013（2026）**：印尼语机器翻译补丁。工程上值得参考（安装器校验原始 `Data.package` 哈希、备份/还原、压缩文本补丁），但没有中文文本可参考；我们仅参考其安装器形态和英文包哈希，不复制译文。
5. **bwproject/SimCity_RUS**：只取其中的官方 `en-us/Data.package` 做英文校对，不使用其俄文补丁。

所以最终采用“**官方繁中底本 + 官方英文校对 + 玩家社区术语**”的路线。

## 三、用英文对照确认并修正的硬误译

以下均先在英文原文中确认语义，再改中文；括号里是旧译或问题描述。不是纯风格调整。

| 概念 | 官方繁中/旧译 | 本版处理 |
|---|---|---|
| Department of Transportation | 邻近拥有“遊戲部門”的城市获批准… | **交通局**：拥有交通局的邻近城市已批准… |
| Gambling HQ / Gaming Division | 賭場總部遊戲部 | **赌场总部赌博部门**（区分 Gaming 赌博与 Casino 赌场） |
| Shuttle Bus Depot | 公車站 / 公交站（被当成 bus stop） | **接驳公交总站**；`Shuttle Bus Lot` → **公交停车场**；`Bus Stop` → **公交站牌** |
| “Build a Town Hall to gain access to the Shuttle Bus Depot!” | 建造镇公所，获得“公交站” | 建造镇公所，**解锁接驳公交总站** |
| “Shuttle Bus Stops need a road connection to an active Shuttle Bus Depot” | 需要连接到运行中的“公交站” | 需要连接到运行中的**接驳公交总站** |
| Garbage Dump | 垃圾處理廠 / 垃圾处理厂 | **垃圾填埋场**（`Garbage Dump Module` → 垃圾填埋场模块） |
| Dump Zone / dump zones | 垃圾處理廠 / 垃圾区 | **填埋区**（“多修几条便道，就能腾出更多空间放置更多填埋区”） |
| “Does not replace the Garbage Dump.” | 不能替代“垃圾处理厂” | 不能替代**垃圾填埋场** |
| “What kind of civilized city dumps their waste in a field?!” | 会把污水倒进“垃圾处理厂”？！ | **把污水直接倒进田地里**？！ |
| “Converts sewage into ground pollution…” | 把未经处理的污水直接排放… | **会把污水转化为地面污染……** |
| “Nuclear explosions … 50 or 60 feet down” | 核电站爆炸如果发生在 50 或 60 英尺以下… | **核爆如果发生在至少 50 或 60 英尺深的地下……** |
| Commerce Division | 商業部門 / 商业部门 | **商务部门** |
| “Add the Commerce Division to the Metals HQ” | 在商业部门增加金属总部（反了） | **为金属总部增设商务部门** |
| “neighboring city with a Commerce Division … Trade Port and electronics trade storage” | 隔壁城市与商业部已获批准…使用的贸易口岸和电子贸易仓储 | **拥有商务部门的邻近城市已批准……使用贸易港和电子产品贸易仓库** |
| Extraction Division | 採礦部門 / 采矿部门 | **开采部门** |
| “Mining and drilling experts at the Extraction Division…” | “采矿部门的采矿和钻孔专家也项目取得加大的…” | 重写为完整通顺的“开采部门……计划提供强化的石油、矿石和煤炭开采设备……” |
| Community College（一处正文） | 社區學院 / 社区学院 | **社区大学**（其余社区大学行保持一致） |
| HazMat / HazMat Fire | 核生化應變 / 生化大火 | **危险物质 / 危险物质火灾**（统一 35 处相关表述） |
| Fusion Reactor Level / fusion power | 核反應爐樓層 / 融合電力 | **聚变反应堆楼层 / 聚变电力**；`Mr. Fusion` 的“融合先生”保留 |
| fusion laser arrays | 融合雷射數組 | **聚变激光阵列** |
| “Delivering plastic to the great works site.” | 運送處理器到偉大工程地點 | **运送塑料到伟大工程地点** |
| Passenger Train Station | 貨運火車站 | **客运火车站**（同一串里的 `Passenger Terminal` 保持“航站楼”） |
| “Plop a Large Fire Station” | 放置一个大型的消防部门 | **放置一座大型消防局** |
| “Avg. Approval Rating” | 平均核準率 / 平均批准率 | **平均支持率** |
| “Pets / Town Hall” 等教程里的 Town Hall | 社區會堂 | **镇公所**（教程、顾问文本统一） |
| Airship Hangar / Airship | 飛船停放棚 / 飛船 | **飞艇机库 / 飞艇**（连同通勤飞艇、飞艇站、飞艇地图等 64 处） |
| “Large Horizontal-Axis Wind Turbine” | 大型横向发电机 | **大型水平轴风力发电机** |
| “office drones”（指上班族） | 办公室机器人们 | **上班族** |
| “recyclables into alloy/plastic/metal” | “将再生的 X 转化为可用的 X” | **将回收物转化为合金/塑料/金属** |
| Fuel Storage Lot / Coal Storage Lot at Trade Port | 石油/煤矿集货地段，且贸易港误写为贸易仓库 | **在贸易仓库增设燃料存储区 / 在贸易港增设煤炭存储区** |
| Storage Lot / lot | 集货地 / 集货地段 | **存储区**（“返回仓库”等 depot 语境单独处理） |
| Sewage tanks | 水槽 | **储罐**；`Sanitizer Tank` → 净化器储罐 |
| “Space Center great work completed! … we do not have a problem.” | 市长为了卫星发射，开始从城市船运处理器到太空中心（整句错位） | **太空中心伟大工程已完工！……我们没问题了。** |
| Solar Farm / Space Center / International Airport 地区公告 | 多处“伟大工作”，甚至把太空中心写成太阳能发电厂 | 逐一按英文改为 **太阳能发电厂/太空中心/国际机场 + 伟大工程** 的对应公告 |

此外还修正了大量配合性表达：地区新闻 `回馈/核准/当机`、顾问文本里的 `社区会堂/伟大建设地点/工作地`、UI 中的 `载入/加载` 语境区分、`航站楼/客运站` 语境区分等。所有改动都以英文原文和场景为准，不搞简单的一刀切。

## 四、官方繁中本身未翻译的英文条目

官方 `zh-tw` 包中有若干表直接保留了英文（检查时 `zh_tw` 与 `en_us` 对应行完全相同、且无汉字）。这些不是繁转简产生的，也不是“旧译”问题。本版从官方英文补译了其中面向玩家的内容：

- `0xddf95134`：教程/目标提示（如“点击供水面板按钮”“放置大型消防局”等）；
- `0xb7b7acea`：新手教程与顾问引导文本；
- `0xe633f6cc`：目标/里程碑提示（如“建设开始！”“等待选择！”）；
- `0xc115d8e5`：专精任务步骤（如“放置一座煤矿”“将金属总部升级到 2 级”）；
- `0xad0261e3`：城市事件/消防提示；
- `0xa78acdde`：未来之城（Cities of Tomorrow）教程与顾问说明；
- `0x2c1d9bde`：部分区域/城市介绍与地名；
- `0xf772907f`：个别可见的学生行为提示。

合计补译 **616 条**（不含调试/作弊/内部资源名/职员名单/品牌专名等有意保留的英文条目）。补译仅依据官方英文原文，不引入第三方译文。

## 五、术语表（最终采用）

| 英文/繁中 | 本版用语 | 备注 |
|---|---|---|
| Sim | 市民 | 不用“模拟市民”长篇累牍 |
| Simoleons | 模拟币 | 保留社区/官方惯称 |
| City Specialization | 城市专精 / 专精 | 不用“专业城市/专业化” |
| Elite MegaTower | 精英超级巨塔 | 社区常用 |
| Great Works | 伟大工程 | 不用“伟大的工作” |
| Town Hall / City Hall | 镇公所 / 市政厅 | 社区攻略常区分两者 |
| Community College | 社区大学 | — |
| Gambling / Casino | 赌博 / 赌场 | 专精/部门/面板用“赌博”，场所建筑用“赌场” |
| Gambling HQ / Gaming Division | 赌博总部 / 赌博部门 | 英文 `Gambling HQ` 不用“赌场总部”；Casino HQ 才用“赌场总部” |
| Commerce Division | 商务部门 | 不用“商业部门” |
| Extraction Division | 开采部门 | 与泛指采矿行为区分 |
| Fusion Reactor / Fusion Power Plant | 聚变反应堆 / 聚变发电厂 | 楼层、技术用“反应堆”，建筑标签用“发电厂” |
| HazMat | 危险物质 | 不用“核生化/生化” |
| Shuttle Bus Depot / Lot / Stop | 接驳公交总站 / 公交停车场 / 公交站牌 | Bus Terminal 叫“公交总站” |
| Garbage Dump / Dump Zone | 垃圾填埋场 / 填埋区 | 不用“垃圾处理厂/垃圾场” |
| Airship | 飞艇 | 不用“飞船” |
| Storage Lot | 存储区 | Depot 叫“贸易仓库/仓库” |
| Airport Passenger Terminal | 航站楼 | 机场建筑仍叫“市立机场” |
| Passenger Train Station | 客运火车站 | 不用“货运火车站” |
| Approval Rating / Happiness | 支持率 / 快乐度 | 保留“快乐度” |
| Ferry / Streetcar / Municipal Airport | 渡轮 / 路面电车 / 市立机场 | 社区惯称 |
| Omega / OmegaCo / ControlNet | 保留英文 | 与 Logo/UI 品牌一致 |
| Cities of Tomorrow | 未来之城 | 社区常用 |

## 六、QA 口径与结果

由 `scripts/localize.py` 生成 `work/zh_cn.jsonl` 并输出 `work/zh_cn_report.json`，检查：

- 表数/字符串数：362 张 / 23,099 条；
- 相对官方繁中变化：**17,927** 条；
- 残留繁体字（OpenCC `t2s` 判定）：**0**；
- 禁用旧译/错译词：**0**（含 模拟市民、菁英、伟大的工作、专业城市、博弈、游戏部门、塞车、壅塞、运作中、志工、仲介、帐单、河川、药局、健检、角子老虎、清洁队员、营业处、资源回收车、市际、垃圾处理厂、商业部门、采矿部门、融合反应/电力、核生化、生化大火、飞艇错写成飞船、集货地、水槽、社区会堂、渡轮总站等）；
- 星标/占位符/HTML 标签等结构标记：逐条与官方繁中（以及存在对应英文时的官方英文）比对，差异 **0**；
- `sc-locale-tool verify`：362 张源表 + 1 个 CSS 覆盖，TGI/键顺序与 `zh-tw/Data.package` 一致；
- 英文关键词交叉检查：`scripts/crosscheck_en.py` 输出 `work/crosscheck_en.json`；在排除未翻译/专名/同义表达后，用于定位和复核硬误译（剩余 flagged 多为“公园/区域/Simoleons/保存”等合法同义表达，不当作错误数）；
- 安装器集成测试：在模拟 `zh-tw` 游戏目录上完成 安装→重复安装（幂等）→卸载→重复卸载，并验证 `Data.package` 始终未变。

> 以上是静态/文件级校验。游戏内真实渲染、字体覆盖与排版需要玩家实机确认；本项目没有在发布流水线中启动游戏。
