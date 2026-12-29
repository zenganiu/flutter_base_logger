# flutter_base_logger

[![License](https://img.shields.io/github/license/mashape/apistatus.svg)](https://github.com/zenganiu/flutter_base_logger)

## Flutter 日志库

一个集 **控制台日志**、**App 内日志记录**、**网络请求记录** 于一体的调试日志库，支持悬浮球一键唤起、日志关键字搜索、按级别筛选、JSON 树形查看与一键复制。

![console输出折叠](./doc/example_1.png)
![app-log记录](./doc/example_2.png)
![app-net记录](./doc/example_3.png)

## 特性

* 四级日志：`debug` / `info` / `warn` / `error`，可分别控制控制台打印与入库记录。
* 网络日志：记录请求方法、URL、请求头、请求参数、响应体、耗时与状态码。
* App 内可视化：日志列表页支持关键字搜索、级别 / 类型筛选、倒序排列、自动淘汰。
* JSON 树形查看：网络响应可折叠展开，便于排查长 JSON。
* 悬浮球：全局拖拽悬浮入口，发布包自动禁用。
* 控制台折叠：配合 IDE 的 `Grep Console` 插件让日志输出更整洁。

## 安装

在 `pubspec.yaml` 中添加：

```yaml
dependencies:
  flutter_base_logger: ^0.0.2
```

## 快速上手

```dart
import 'package:flutter_base_logger/flutter_base_logger.dart';

// 普通日志
Logger.debug('debug 内容', title: 'debug');
Logger.info('info 内容', title: 'info');
Logger.warn('warn 内容', title: 'warn');
Logger.error('error 内容', title: 'error');

// 网络请求日志
Logger.net(
  api: '/api/user',
  url: 'https://example.com/api/user',
  method: 'POST',
  headers: {'content-type': 'application/json;charset=utf-8'},
  parameters: '{"id": 1}',
  responseBody: '{"code": "00000", "message": "成功"}',
  spendTime: 120,
  statusCode: 200,
);
```

## 配置

### 全局开关

```dart
// 关闭后所有日志不再打印与记录
Logger.setLogEnabled(false);
```

### 日志配置

```dart
Logger.setLogConfig(
  hasReverse: true,      // 日志列表倒序展示（最新在上）
  hasPrintLog: true,     // 控制台输出普通日志
  hasWriteLog: true,     // 普通日志写入 App 内记录
  hasPrintNet: true,     // 控制台输出网络日志
  hasWriteNet: true,     // 网络日志写入 App 内记录
  maxLimit: 100,         // 各类型最大记录条数，超出自动淘汰
);
```

> 以上所有参数均为可选，未传的参数保持原值。

### 清空记录

```dart
Logger.clear(); // 同时清空普通日志与网络日志
```

### 单次调用覆盖

每条日志都可以临时覆盖全局配置，不受 `hasWriteLog` / `hasPrintNet` 影响：

```dart
// 只打印、不入库
Logger.info('临时调试', hasWriteLog: false);

// 只入库、不打印
Logger.net(api: '/api/order', hasPrintNet: false);
```

## 唤起日志页面

### 方式一：悬浮球（推荐）

在 App 首页（如 `MaterialApp` 的 `home`）的 `initState` 中调用：

```dart
DOverlayDebugView.show(context: context);
```

悬浮球支持拖拽、靠边吸附，发布包（`kReleaseMode`）自动失效，无需手动判断。

### 方式二：直接跳转

```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => const DLoggerListPage()),
);
```

## net 参数说明

| 参数 | 类型 | 默认值 | 说明 |
| --- | --- | --- | --- |
| `api` | `String` | 必填 | 接口名称（列表页标题） |
| `url` | `String` | `''` | 完整请求地址 |
| `method` | `String` | `''` | 请求方法，如 `GET` / `POST` |
| `headers` | `Object` | `''` | 请求头，Map 或 JSON 字符串均可 |
| `parameters` | `Object` | `''` | 请求参数，Map 或 JSON 字符串均可 |
| `responseBody` | `Object` | `''` | 响应体，Map 或 JSON 字符串均可 |
| `spendTime` | `int` | `0` | 耗时（毫秒） |
| `statusCode` | `int` | `0` | HTTP 状态码，`0` 表示未知 |
| `showDetail` | `bool` | `false` | 是否默认展开详情 |
| `hasPrintNet` | `bool?` | `true` | 本次是否打印到控制台 |
| `hasWriteNet` | `bool?` | `true` | 本次是否写入记录 |

## IDEA 使用 `Grep Console` 插件配置

在 `Folding` 配置中添加 `.*Data:.*`、`.*ResponseBody:.*`、`.*Parameters:.*`、`.*Header:.*` 表达式，如图所示：

<br>

![console输出折叠](./doc/console_fold.png)