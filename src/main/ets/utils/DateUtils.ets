/**
 *DateUtils.ets
 *简要描述：
 *作者：fly
 *日期：2025/10/31
 */
/**
 * 日期处理工具类
 */
export class DateUtils {
  /**
   * 格式化时间戳为指定格式字符串
   * @param {number | Date} timestamp - 时间戳或 Date 对象
   * @param {string} formatStr - 格式模板，如 "yyyy-MM-dd HH:mm:ss"
   * @returns {string}
   */
  public static format(timestamp: number | Date, formatStr: string = 'yyyy-MM-dd HH:mm:ss'): string {
    const date = timestamp instanceof Date ? timestamp : new Date(timestamp);
    const pad = (n: number) => n.toString().padStart(2, '0');

    const year = date.getFullYear();
    const month = pad(date.getMonth() + 1);
    const day = pad(date.getDate());
    const hour = pad(date.getHours());
    const minute = pad(date.getMinutes());
    const second = pad(date.getSeconds());

    return formatStr
      .replace(/yyyy/g, year.toString())
      .replace(/MM/g, month)
      .replace(/dd/g, day)
      .replace(/HH/g, hour)
      .replace(/mm/g, minute)
      .replace(/ss/g, second);
  }

  /**
   * 农历转公历（简化示例，实际需引入农历算法库）
   * @param lunarYear
   * @param lunarMonth
   * @param lunarDay
   * @returns {Date | null} 对应的公历日期
   *
   * 🔔 提示：推荐使用第三方库如 `solar-lunar` 实现精确转换
   */
  public static lunarToSolar(lunarYear: number, lunarMonth: number, lunarDay: number): Date | null {
    console.warn('lunarToSolar is a placeholder. Consider using a lunar calendar library.');
    // 示例：返回一个假定的日期（实际应计算）
    try {
      // 这里只是一个示意，真实逻辑非常复杂
      return new Date(lunarYear, lunarMonth - 1, lunarDay); // 简单映射，不准确
    } catch {
      return null;
    }
  }

  /**
   * 获取当前时间戳（毫秒）
   * @returns {number}
   */
  public static now(): number {
    return Date.now();
  }
}