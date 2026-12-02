import { webview } from '@kit.ArkWeb';
import { BusinessError } from '@kit.BasicServicesKit';

// 仅使用 ArkWeb 自带的持久化 Cookie 存储，不读取或复制登录凭据。
export class LoginCookieStore {
  static enable(): void {
    try {
      webview.WebCookieManager.putAcceptCookieEnabled(true);
    } catch (err) {
      const e = err as BusinessError;
      console.warn(`LoginCookieStore enable failed: ${e.code}`);
    }
  }

  static save(): void {
    try {
      webview.WebCookieManager.saveCookieAsync()
        .then(() => {
          console.info('LoginCookieStore: cookies saved');
        })
        .catch((err: BusinessError) => {
          console.warn(`LoginCookieStore save failed: ${err.code}`);
        });
    } catch (err) {
      const e = err as BusinessError;
      console.warn(`LoginCookieStore save failed: ${e.code}`);
    }
  }
}
