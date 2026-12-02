import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit';
import { window } from '@kit.ArkUI';
import { webview } from '@kit.ArkWeb';
import { BusinessError } from '@kit.BasicServicesKit';
import { NotificationService } from '../services/NotificationService';
import { LoginCookieStore } from '../services/LoginCookieStore';

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    try {
      webview.WebviewController.initializeWebEngine();
    } catch (_) {}
    LoginCookieStore.enable();
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    windowStage.loadContent('pages/Index', (err: BusinessError) => {
      if (err.code) {
        console.error(`loadContent failed: ${err.code} ${err.message}`);
      }
    });
  }

  onBackground(): void {
    // 退到后台前尽早提交 ArkWeb 的持久化 Cookie。
    LoginCookieStore.save();
  }

  onDestroy(): void {
    LoginCookieStore.save();
    // 应用真正退出/Ability 被销毁时移除常驻快捷卡片。
    NotificationService.cancelControlPanel();
  }
}
