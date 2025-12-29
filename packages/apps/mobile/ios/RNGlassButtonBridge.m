#import <React/RCTViewManager.h>
#import <React/RCTComponent.h>

// 把 Swift 里的 RNGlassButton（其实是 RNGlassButtonManager）导出为一个 RN 组件
@interface RCT_EXTERN_MODULE(RNGlassButton, RCTViewManager)

RCT_EXPORT_VIEW_PROPERTY(titleText, NSString)
RCT_EXPORT_VIEW_PROPERTY(variant, NSString)
RCT_EXPORT_VIEW_PROPERTY(disabled, BOOL)
RCT_EXPORT_VIEW_PROPERTY(onGlassPress, RCTDirectEventBlock)

@end
