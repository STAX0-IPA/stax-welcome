#import <UIKit/UIKit.h>

static void showWelcomeAlert() {
    static BOOL hasShown = NO;
    if (hasShown) return;
    hasShown = YES;

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        UIWindow *window = nil;
        for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
            if (scene.activationState == UISceneActivationStateForegroundActive && [scene isKindOfClass:[UIWindowScene class]]) {
                window = ((UIWindowScene *)scene).windows.firstObject;
                break;
            }
        }
        if (!window) {
            window = [UIApplication sharedApplication].keyWindow;
        }
        UIViewController *rootVC = window.rootViewController;
        while (rootVC.presentedViewController) {
            rootVC = rootVC.presentedViewController;
        }
        if (!rootVC) return;

        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"𝑺𝑻𝑨𝑿"
                                                                       message:@"تم تعديل بواسطة @STAX0\nالمطور الرئيسي محمود الزبيدي\nالدخول للقناة للمزيد من التطبيقات"
                                                                preferredStyle:UIAlertControllerStyleAlert];

        UIAlertAction *joinAction = [UIAlertAction actionWithTitle:@"دخول القناة"
                                                             style:UIAlertActionStyleDefault
                                                           handler:^(UIAlertAction * _Nonnull action) {
            NSURL *url = [NSURL URLWithString:@"https://t.me/STAX2"];
            if ([[UIApplication sharedApplication] canOpenURL:url]) {
                [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
            }
        }];

        UIAlertAction *closeAction = [UIAlertAction actionWithTitle:@"إغلاق"
                                                              style:UIAlertActionStyleCancel
                                                            handler:nil];

        [alert addAction:joinAction];
        [alert addAction:closeAction];
        [rootVC presentViewController:alert animated:YES completion:nil];
    });
}

%ctor {
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification
                                                      object:nil
                                                       queue:[NSOperationQueue mainQueue]
                                                  usingBlock:^(NSNotification * _Nonnull note) {
        showWelcomeAlert();
    }];
}
