/**
 *MathKit.ets
 *简要描述：
 *作者：fly
 *日期：2025/10/31
 */

/**
 * 数学计算工具类
 */
export class MathKit {
  /**
   * 生成指定范围内的随机整数 [min, max]
   * @param min
   * @param max
   * @returns {number}
   */
  public static randomInt(min: number, max: number): number {
    const lower = Math.ceil(Math.min(min, max));
    const upper = Math.floor(Math.max(min, max));
    return Math.floor(Math.random() * (upper - lower + 1)) + lower;
  }

  /**
   * 数值格式化（支持千分位、小数位）
   * @param value - 数值
   * @param pattern - 格式模板，如 '#,###.00'
   * @returns {string}
  *
  * 示例：
   *  formatNumber(123456.789, '#,###.00') → "123,456.79"
   */
  public static formatNumber(value: number, pattern: string): string {
    const formatNumber = pattern.split('.');
    const integerPattern = formatNumber[0];
    const decimalPattern = formatNumber[1];
    const hasThousandSeparator = integerPattern.includes(',');

    let result = '';

    // 处理小数部分
    let decimalPlaces = 0;
    if (decimalPattern) {
      decimalPlaces = decimalPattern.length;
      value = Number(value.toFixed(decimalPlaces)); // 四舍五入
    }

    const parts = value.toFixed(decimalPlaces).split('.');
    let intPart = parts[0];
    const decPart = parts[1] || '';

    // 添加千分位
    if (hasThousandSeparator) {
      intPart = intPart.replace(/\B(?=(\d{3})+(?!\d))/g, ',');
    }

    result = intPart;
    if (decimalPlaces > 0 && decPart) {
      result += '.' + decPart;
    }

    return result;
  }

  /**
   * 计算圆的周长
   * @param radius
   * @returns {number}
   */
  public static circumference(radius: number): number {
    return 2 * Math.PI * radius;
  }

  /**
   * 角度转弧度
   * @param degrees
   * @returns {number}
   */
  public static toRadians(degrees: number): number {
    return (degrees * Math.PI) / 180;
  }

  /**
   * 弧度转角度
   * @param radians
   * @returns {number}
   */
  public static toDegrees(radians: number): number {
    return (radians * 180) / Math.PI;
  }
}