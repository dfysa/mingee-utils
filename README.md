# @mingee/utils

## 简介

`@mingee/utils` 是一个轻量级通用工具库，专为 HarmonyOS 应用开发设计。该包提供了日志管理、字符串处理、日期转换、数学计算等常用功能，帮助开发者提升开发效率，统一项目基础能力。

当前版本包含以下核心工具类：
- `Logger`：封装 HarmonyOS `hilog` 日志系统，支持分级输出。
- `StringUtils`：提供 UUID 生成、Base64 编解码、手机号/邮箱校验等常用字符串操作。
- `DateUtils`：支持时间戳格式化、公历/农历转换等日期处理功能。
- `MathKit`：提供随机数生成、数值格式化（如千分位）、角度与弧度转换等数学工具。

## 安装

使用 OHPM（OpenHarmony Package Manager）安装该包：

```bash
ohpm install @mingee/utils
```
## 使用示例

 
```  
// 引入
import { Logger } from '@mingee/utils';
import { StringUtils } from '@mingee/utils';
import { DateUtils } from '@mingee/utils';
import { MathKit } from '@mingee/utils';

Logger.info('App launched', 'version 1.0');
Logger.debug('User logged in', 'user_001');
Logger.warn('Network request slow');
Logger.error('Image load failed', 'timeout');

const uuid = StringUtils.generateUUID(); // 生成唯一标识
const isEmail = StringUtils.isEmail('test@example.com'); // 校验邮箱
const encoded = StringUtils.base64Encode('Hello'); // Base64 编码
const decoded = StringUtils.base64Decode(encoded); // Base64 解码

const now = DateUtils.now(); // 当前时间戳
const formatted = DateUtils.format(now, 'yyyy-MM-dd HH:mm:ss'); // 格式化输出
const solarDate = DateUtils.lunarToSolar(2025, 1, 1); // 农历转公历（实验性）

const random = MathKit.randomInt(1, 100); // 生成 1~100 的随机整数
const formatted = MathKit.formatNumber(123456.789, '#,###.00'); // 格式化为 "123,456.79"
const radians = MathKit.toRadians(180); // 角度转弧度
const degrees = MathKit.toDegrees(Math.PI); // 弧度转角度

```