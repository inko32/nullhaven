# Nullhaven（虚空仓库 / 随身领域）

[English](README.md) | [简体中文](README_CN.md)

基于 **Minecraft Java 26.3 ~ 26.4.1** 的纯数据包（无需任何 Mod / 客户端扩展）。
将玩家的建筑、物资与生物独立存放在自定义虚空维度 `nullhaven:void` 中，实现跨存档的“随身家园”。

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
* **默认属性**：效率 64、时运 66、不可破坏（效率与不可破坏的提示已隐藏）。
* **专属能力**：集挖掘、附魔切换、跨维度传送与传送门激活于一体，无需其他道具。

---

## 三、 交互操作

手持 `Null Wand` 支持以下交互：

| 交互目标 | 操作方式 | 效果 |
| --- | --- | --- |
| **传送自己** | 潜行 + 右键（空气或方块） | 记录当前位置为记忆锚点，传送至 Nullhaven `(3.5, 66, 3.5)`（下方两格为从 `(0, 64, 0)` 到 `(15, 64, 15)` 的 16×16 隐形屏障平台）；在 Nullhaven 内再次操作则返回原世界。 |
| **传送生物 / 掉落物** | 潜行 + 右键目标实体 | 准星指向 6 格内的生物或掉落物时，优先将目标送入 Nullhaven，不会传送自己；在 Nullhaven 内对生物再次操作则将其送回**玩家当前的记忆锚点**。 |
| **创建传送门** | 手持魔杖右键 **轻质测重压力板** | 将压力板激活为 Nullhaven 传送门，生成绑定 Marker 并出现金色粒子。 |
| **切换附魔模式** | 手持 `Null Wand` 非潜行右键 | 在 Fortune（时运）与 Silk Touch（精准采集）之间切换。 |
| **虚空祝福** | 从地面跳跃后腾空期间右键（非潜行） | 获得 8 分钟夜视与 8 分钟生命回复 V；创造模式飞行、鞘翅滑翔、游泳或直接走落悬崖不会触发。 |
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

> 注：玩家的返回锚点独立保存在 `<存档>/data/nullhaven/command_storage.dat` 中，不随维度文件夹迁移。在新世界中首次使用魔杖进入 Nullhaven 即会自动记录新锚点；若直接踩旧传送门返回，则会安全回退至新世界主世界出生点附近。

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
        ├── advancement/              # using_item(右键方块/空气) / player_interacted_with_entity(右键实体)
        ├── dimension/void.json       # 纯空气 Flat 生成器，无结构、无地形
        ├── dimension_type/void.json  # 与主世界天空、时钟及天气完全同步、禁止自然刷怪
        ├── worldgen/biome/void.json  # 空生物生成列表、无降水
        ├── recipe/null_wand.json     # 魔杖合成表（含 consumable 组件实现右键空气检测）
        ├── predicate/                # 潜行(input.sneak)、手持魔杖检测、维度位置检测
        ├── tags/                     # 传送门方块、危险方块、忽略实体标签
        └── function/
            ├── wand/                 # 交互分发、附魔切换与视线射线检测
            ├── portal/               # 传送门粒子、踩踏检测、方块破坏自动注销
            ├── storage/              # 基于 UUID 宏命令匹配的玩家锚点 Storage 存取
            └── teleport/             # 跨维度传送、3×3 安全落点搜索、危险区域回退
```

### 26.x 版本适配要点
1. **右键空气检测**：利用 1.20.5+ 物品组件 `minecraft:consumable`（0.25s 消耗 + `none` 动画），配合 `minecraft:using_item` 进度触发器实现，无需依赖胡萝卜钓竿或 MOD。
2. **宏命令传参**：由于宏参数会将 NBT `double` 序列化为带 `d` 后缀的字符串（如 `100.5d`），返回锚点时将坐标转换为整数方块坐标并在落点中心 `+0.5` 传送。
3. **实体自定义数据**：26.x 实体序列化键为小写 `data`（旧版为 `CustomData`），用于记录生物/物品的往返锚点。
4. **潜行判定**：使用 `entity_properties` 下的 `minecraft:type_specific/player -> input -> sneak`。
5. **跳跃判定**：`tick` 中检测地面起跳（`flags.is_on_ground=true` 且 `input.jump=true`，排除飞行/游泳）并记录 20 tick 腾空窗口，右键时通过 `flags` 排除 `is_flying` / `is_fall_flying` / `is_swimming`，确保仅跳跃时触发增益。

---

## 六、 自检与卸载

* **卸载**：执行 `/function` 清理或直接移除数据包即可；虚空维度中的 Marker 实体在压力板不存在时会自动清除。
* **重置平台**：若需重建初始 16×16 屏障平台（从 `(0, 64, 0)` 到 `(15, 64, 15)`），可在 Nullhaven 中执行 `/fill 0 64 0 15 64 15 barrier`。
