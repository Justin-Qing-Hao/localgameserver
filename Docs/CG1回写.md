# 回写 CG1 配置

需要 Node.js 18 或更高版本，无需 npm 安装依赖。工具位于 `air_app/解包文件`，使用同目录下的 `unpack-cg1.cjs` 和 `cg1-lib`。当前版本的 CG1 扩展名是 .swf，内容是独立压缩的配置表。

## 操作

1. 关闭游戏客户端。在目标一体版的 `air_app/解包文件` 双击 `解析CG1.cmd`，等导出完成。
2. 从新生成的 `解包结果/对应CG1/原始导出/config/cg1_20261214_1_newConfig` 中取出要改的表。建议将这些表复制到单独的文件夹中编辑。保留原文件名、完整内容、字段类型，保存为 UTF-8。
3. 双击 `回写CG1.cmd` 多选 JSON，也可以直接拖放文件或一个文件夹。文件夹仅读取第一层的所有 JSON。每份 JSON 替换同名整表，缺少的记录不会自动补回。不要将整份服务端 config 拖入。
4. 默认目标由同一客户端 `assets/data` 中最新的 `gameresources_*.xml` 确定。若需指定另外一份 CG1，将它与 JSON 一起拖到脚本上。核对窗口显示的目标路径和 JSON 清单，输入 Y 回车确认，直接回车取消。
5. 先在临时文件中重新解包、比对选中的表，再逐字节比对其他原始块。验证通过后在目标文件旁的 `回写备份` 目录保存一份原文件，再替换目标。无变化则跳过。重启客户端加载。恢复时关闭游戏，把对应的 .bak 复制回目标目录并改回原来的文件名。

工具不修改资源清单、服务端配置、存档或 game.swf。需要服务端参与结算的表应同步调整服务端对应字段。结构校验不能代替具体玩法测试。

## 命令行

在 `air_app/解包文件` 目录执行。使用 `--out` 可先另存验证，不会覆盖已存在的目标。

```powershell
node .\pack-cg1.cjs .\FashionExtract.json --out .\宝珠测试.swf
node .\pack-cg1.cjs .\FashionExtract.json .\Prop.json --in-place
node .\pack-cg1.cjs .\宝珠测试.swf .\待回写 --in-place
```

## 时装宝珠示例

[40 级示例](CG1示例/时装宝珠40级/FashionExtract.json) 基于 25 级客户端的原表，保留材料和说明。每级 60000 经验，时装属性与套装加成每级增加 5 个百分点。等级上限为 N 时，extractExp 需要 N 项，basicAtt、suitAtt 都需要 N+1 项，第一项对应 0 级。

服务端当前优先使用 `config/FashionExtract.json`，其次是 `config/game-config/FashionExtract.json`。本次核对的两份服务端表均为 40 级，经验只有 39 项。要正常升到 40 级，需同步补上第 40 项经验并重启服务端。仅将示例回写到客户端不会更新服务端。

## 验证

在仓库根目录运行 `node tests/Cg1WriteChecks.cjs` 和 `node tests/Cg1Checks.cjs`。两者使用临时目录，不写正式 CG1。
