## 0.0.3

### Bug 修复
*  修复 `NetEntity.toString()` 请求与响应字段写反的问题
*  修复网络类型筛选始终只显示 `All` 的问题，现在会按 `NetType` 自动注册筛选项
*  修复网络请求默认状态码 `100` 语义错误，改为 `0`（表示未知）
*  修复悬浮球 `OverlayEntry` 无法传递、`markNeedsBuild()` 全部无效的问题
*  修复列表滚动按钮 `maxScrollExtent * 2` 的写法，改为直接滚动到边界
*  修复网络日志列表在同时勾选 `All` 与具体类型时筛选失效的问题

### 清理
*  删除从未被读取的死代码：`NetEntity._map`、`PrintEntity._map`、`showDetail` 字段及参数、`copyWith()`、`getFileInfo()`、`printPrettyJson()`、`netRequest()`、`_longPress()`
*  移除悬浮球拖拽过程中冗余的 `markNeedsBuild()` 调用
*  `NetEntity` 构造后不变的字段全部改为 `final`
*  补全缺失的类型注解（`hasWriteLog`、`show()` 返回值等）

### 改进
*  导出 JSON 树形查看器模块（`DJsonViewPage`、`JsonView`），之前对包使用者不可见
*  新增 6 个单元测试覆盖核心日志写入、开关、淘汰与清空逻辑

### Breaking
*  移除 `Logger.net()` 的 `showDetail` 参数（从未生效）
*  移除 `PrintEntity.copyWith()`（从未被调用）

## 0.0.2
*  适配flutter 3.47.9

## 0.0.1

*  第一个版本