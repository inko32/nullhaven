# Nullhaven（虚空仓库 / 随身领域）

[English](README.md) | [简体中文](README_CN.md)

基于 **Minecraft Java 26.3 ~ 26.4.1** 的纯数据包（无需任何 Mod / 客户端扩展）。
将玩家的建筑、物资与生物独立存放在自定义虚空维度 `nullhaven:void` 中，实现跨存档的“随身家园”。

> 📖 全部内部函数参考（每个 `.mcfunction` 的功能、计分板、标签与存储结构）：[FUNCTIONS.md](FUNCTIONS.md)。

---

## 一、 安装方法

### 单人游戏（含 PrismLauncher）
1. 关闭世界或确保游戏未占用存档。
2. 将 `nullhaven` 文件夹（或 `nullhaven.zip` 压缩包）复制到存档的 `datapacks` 目录：
   ```
   <游戏目录>/saves/<你的存档名>/datapacks/nullhaven
   ```
   > PrismLauncher 实例路径通常为：
   > `~/.local/share/PrismLauncher/instances/26.4.1/minecraft/saves/<存档名>/datapacks/`
3. **首次安装请退出存档重新进入**（或重启服务器），让游戏在世界加载时注册自定义维度；仅输入 `/reload` 无法动态注册新维度。进入后聊天栏出现 `[Nullhaven] Datapack loaded...` 即表示安装成功。

### 服务器
将 `nullhaven` 放入服务端的 `world/datapacks/` 目录，重启服务器或执行 `/reload`。

> **从旧版 `void_storage` 升级**：请先将旧存档中的 `dimensions/inkoworld/void/` 重命名为 `dimensions/nullhaven/void/`，并将 `data/inkoworld/command_storage.dat` 移至 `data/nullhaven/command_storage.dat`，再启动世界。

---

## 二、 获取与合成：Null Wand（附魔下界合金镐）

**合成配方**（2×2 四格配方，背包合成栏即可制作）：

| 铁锭 | 铁锭 |
| :---: | :---: |
| 木棍 | 钻石 |

* 管理员可直接输入 `/function nullhaven:give_wand` 获取。
* **默认属性**：效率 64、时运 66、抢夺 10、不可破坏、+12 攻击伤害、2.5 攻击速度（附魔、不可破坏与属性修饰符的提示已隐藏）。
* **死亡保留**：即使世界规则为死亡掉落（`keepInventory=false`），背包中携带的 Null Wand 也会在死亡时自动保留并在重生后原样返还（含当前 Region 编号与时运/精准采集模式）；已存入箱子或提前丢弃的魔杖不会触发返还。
* **多玩家独立区域（Region）**：
  * 每把魔杖都带有 `nullhaven_region` 标签（存储于 `minecraft:custom_data`）。每次合成新魔杖会自动分配递增的编号（0、1、2…），并将首个区域绑定到玩家 UUID。
  * 区域 `r` 对应 Nullhaven 内的 `(r×5120, 64, 0)` 起始的 16×16 屏障平台（落点为 `r×5120+3.5, 66, 3.5`），平台仅在传送抵达时按需生成/修复，不会在世界创建时预生成。
  * 传送目的地始终以**手持魔杖或踩下的传送门所绑定的 `nullhaven_region`** 为准，与使用者本人无关（例如玩家 1 使用 `nullhaven_region=2` 的魔杖或用其激活压力板传送门，都会前往 region 2）。切换附魔模式不会丢失 `nullhaven_region` 标签。
* **专属能力**：集挖掘、附魔切换、跨维度传送与传送门激活于一体，无需其他道具。

---

## 三、 交互操作

手持 `Null Wand` 支持以下交互：

| 交互目标 | 操作方式 | 效果 |
| --- | --- | --- |
| **传送自己** | 潜行 + 右键（空气或方块） | 记录当前位置为记忆锚点，传送至 Nullhaven `(3.5, 66, 3.5)`（下方两格为从 `(0, 64, 0)` 到 `(15, 64, 15)` 的 16×16 隐形屏障平台）；在 Nullhaven 内再次操作则返回原世界。 |
| **传送生物 / 掉落物** | 潜行 + 右键目标实体 | 准星指向 6 格内的生物或掉落物时，优先将目标送入 Nullhaven，不会传送自己；在 Nullhaven 内对生物再次操作则将其送回**玩家当前的记忆锚点**。 |

**记忆锚点语义（v1.2）**
* **每次进入 Nullhaven 都会自动保存锚点**——无论用魔杖（潜行+右键）还是踩传送门——以你传送瞬间站立的精确位置为准，覆盖旧锚点。
* 锚点**持久保留**：返回时不消耗，每次回来都落在你**最近一次进虚空时的位置**。
* 虚空内的跨区移动（换区魔杖、跨区传送门）不会改动锚点。 |
| **创建传送门** | 手持魔杖右键 **轻质测重压力板** | 将压力板激活为 Nullhaven 传送门，生成绑定 Marker 并出现金色粒子。 |
| **切换附魔模式** | 手持 `Null Wand` 非潜行右键 | 在 Fortune（时运）与 Silk Touch（精准采集）之间切换。 |
| **虚空祝福** | 从地面跳跃后腾空期间右键（非潜行） | 获得 8 分钟夜视与 8 分钟生命回复 V；创造模式飞行、鞘翅滑翔、游泳或直接走落悬崖不会触发。 |
| **滞留打击** | **Silk Touch（精准采集）模式下潜行 + 左键**生物 | Silk Touch 模式是捕捉档，只造成 1 点伤害，随后该生物获得 `PersistenceRequired:1b`（永不消失）+ `Invulnerable:1b`（免疫一切伤害，仅虚空伤害与 `/kill` 除外）；若目标当前是幼体（`Age` 为负）才冻结为 `Age:-32768` 保持幼体，成年生物不改动年龄。Fortune（时运）模式保持 13 点满额攻击，左键即原版攻击行为。 |
| **使用传送门** | 玩家 / 生物 / 掉落物踩上压力板 | 自动触发跨维度传送（离开传送门前不会重复触发）。 |
| **拆除传送门** | 挖掉或破坏压力板 | 自动清除绑定的 Marker 实体与粒子效果。 |

---

## 四、 存档解耦与跨世界迁移

所有 Nullhaven 地形与建筑都保存在独立目录中：
```
<存档目录>/dimensions/nullhaven/void/
```

**迁移步骤**：
1. 在新存档中先安装本数据包并进入一次世界（生成目录结构）。
2. 关闭两个存档，将旧存档的 `dimensions/nullhaven/void/` 整个复制替换到新存档的对应位置。
3. 进入新存档，Nullhaven 内所有建筑与物资原封不动。

> 注：玩家的返回锚点独立保存在 `<存档>/data/nullhaven/command_storage.dat` 中，不随维度文件夹迁移。由于每次进入都会重新保存锚点，迁移到新世界后下次进入即自动刷新。

**安全返回保护**：
* 离开 Nullhaven 时，系统会搜索记忆锚点附近的 3×3 范围，寻找无窒息、无岩浆/火焰的坚实落脚点。
* 若原坐标在新世界中已变为高空、岩浆湖等危险地形，或原维度不存在，系统会自动扫描地表并将玩家安全回退至主世界出生点附近。

---

## 五、 技术架构（适配 26.x 新特性）

```
nullhaven/
├── pack.mcmeta                       # min_format: 121, max_format: 129 (兼容 26.3 ~ 26.4.1)
└── data/
    ├── minecraft/tags/function/      # load.json / tick.json 入口
    └── nullhaven/
        ├── advancement/              # using_item(右键) / 实体交互 / inventory_changed(魔杖死亡保留备份)
        ├── dimension/void.json       # 纯空气 Flat 生成器，无结构、无地形
        ├── dimension_type/void.json  # 与主世界天空、时钟及天气完全同步、禁止自然刷怪
        ├── worldgen/biome/void.json  # 空生物生成列表、风暴时与主世界同步降雨
        ├── recipe/null_wand.json     # 魔杖合成表（含 consumable 组件实现右键空气检测）
        ├── predicate/                # 潜行(input.sneak)、手持魔杖检测、维度位置检测
        ├── tags/                     # 传送门方块、危险方块、忽略实体标签
        └── function/
            ├── wand/                 # 交互分发、附魔切换与视线射线检测
            ├── portal/               # 传送门粒子、踩踏检测、方块破坏自动注销
            ├── storage/              # 基于 UUID 宏命令匹配的玩家锚点与魔杖备份 Storage 存取
            └── teleport/             # 跨维度传送、3×3 安全落点搜索、危险区域回退
```

### Region 管理指令

| 指令 | 作用 |
| --- | --- |
| `/function nullhaven:set_wand_region {region: N}` | 将手持魔杖的 `nullhaven_region` 标签设置为 `N`（若玩家尚未绑定 UUID 区域则一并绑定；若 `N` 大于等于全局计数则同步推进计数器）。负值会被钳制为 `0`。 |
| `/function nullhaven:set_uuid_region {region: N}` | 将当前玩家的 UUID 绑定到指定 region `N`。 |
| `/function nullhaven:set_user_region {region: N, user: "name"}` | 将指定用户的 UUID 绑定到 region `N`（支持已下线的历史玩家：在线时立即解析，否则通过服务器的连接记录解析，最多等待约 4 秒）。控制台可用。 |
| `/data modify storage nullhaven:temp appearance_arg.item set value "minecraft:blaze_rod"` 然后 `/function nullhaven:set_wand_appearance` | 将手持魔杖的外观改为指定物品的模型（写入 `item_model` 组件，切模式/改 region/死亡恢复均不丢失）。 |
| 同上先设 `appearance_arg.item` 与 `appearance_arg.target`，再 `/function nullhaven:set_wand_appearance_target` | 同上，作用于选择器匹配实体的手持魔杖（控制台可用）。 |
| `/function nullhaven:set_wand_region_target {region: N, target: "@a"}` | 给选择器匹配实体的手持魔杖盖章 region `N`，未绑定的 UUID 一并绑定（控制台可用）。 |
| `/function nullhaven:give_wand` | 获取一把绑定到当前玩家 UUID 所属 region 的魔杖（尚未绑定时自动分配）。 |

> 全局递增计数 `next_region` 与 UUID 绑定表 `player_regions` 均持久化保存在 `<存档>/data/nullhaven/command_storage.dat` 中，无需在主世界放置命令方块。

### 26.x 版本适配要点
1. **右键空气检测**：利用 1.20.5+ 物品组件 `minecraft:consumable`（0.25s 消耗 + `none` 动画），配合 `minecraft:using_item` 进度触发器实现，无需依赖胡萝卜钓竿或 MOD。
2. **宏命令传参**：由于宏参数会将 NBT `double` 序列化为带 `d` 后缀的字符串（如 `100.5d`），返回锚点时将坐标转换为整数方块坐标并在落点中心 `+0.5` 传送。
3. **实体自定义数据**：26.x 实体序列化键为小写 `data`（旧版为 `CustomData`），用于记录生物/物品的往返锚点。
4. **潜行判定**：使用 `entity_properties` 下的 `minecraft:type_specific/player -> input -> sneak`。
5. **跳跃判定**：`tick` 中检测地面起跳（`flags.is_on_ground=true` 且 `input.jump=true`，排除飞行/游泳）并记录 20 tick 腾空窗口，右键时通过 `flags` 排除 `is_flying` / `is_fall_flying` / `is_swimming`，确保仅跳跃时触发增益。
6. **新魔杖识别**：利用 `minecraft:recipe_crafted` 进度触发器结合 `inventory_changed` 扫描缺少 `nullhaven_region` 标签的新合成魔杖，通过临时物品实体无损写入 `custom_data.nullhaven_region`；跨维度抵达目标区域后按实体队列异步生成平台并释放临时 `forceload`，支持多人同时前往不同区域。

---

## 六、 自检与卸载

* **卸载**：执行 `/function` 清理或直接移除数据包即可；虚空维度中的 Marker 实体在压力板不存在时会自动清除。
* **重置平台**：若需重建初始 16×16 屏障平台（从 `(0, 64, 0)` 到 `(15, 64, 15)`），可在 Nullhaven 中执行 `/fill 0 64 0 15 64 15 barrier`。
