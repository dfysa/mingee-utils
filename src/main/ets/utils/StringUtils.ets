/**
 *StringUtils.ets
 *简要描述：
 *作者：fly
 *日期：2025/10/31
 */

/**
 * 字符串处理工具类
 */
export class StringUtils {
  /**
   * 生成 UUID v4
   * @returns {string} UUID 字符串
   */
  public static generateUUID(): string {
    return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, (c) => {
      const r = (Math.random() * 16) | 0;
      const v = c === 'x' ? r : (r & 0x3) | 0x8;
      return v.toString(16);
    });
  }

  /**
   * Base64 编码
   * @param {string} str - 待编码字符串
   * @returns {string} Base64 编码结果
   */
  public static base64Encode(str: string): string {
    return globalThis.btoa(unescape(encodeURIComponent(str)));
  }

  /**
   * Base64 解码
   * @param {string} str - Base64 编码字符串
   * @returns {string} 解码后字符串
   */
  public static base64Decode(str: string): string {
    return decodeURIComponent(escape(globalThis.atob(str)));
  }

  /**
   * 校验是否为合法邮箱
   * @param {string} email
   * @returns {boolean}
   */
  public static isEmail(email: string): boolean {
    const regex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
    return regex.test(email.trim());
  }

  /**
   * 校验是否为合法手机号（中国大陆）
   * @param {string} phone
   * @returns {boolean}
   */
  public static isMobile(phone: string): boolean {
    const regex = /^1[3-9]\d{9}$/;
    return regex.test(phone.trim());
  }
}