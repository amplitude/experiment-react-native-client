#import <React/RCTBridgeModule.h>

#ifdef RCT_NEW_ARCH_ENABLED
#import <RNExperimentReactNativeClientSpec/RNExperimentReactNativeClientSpec.h>
#endif

// Codegen emits the spec as a C++ header inside the ReactCodegen pod, not as a
// Swift module, so the TurboModule bridge must live here. Swift holds only the logic.
@interface ExperimentReactNativeClientImpl : NSObject
- (void)getApplicationContext:(RCTPromiseResolveBlock)resolve
                    rejecter:(RCTPromiseRejectBlock)reject;
@end

@interface ExperimentReactNativeClient : NSObject <RCTBridgeModule
#ifdef RCT_NEW_ARCH_ENABLED
                                               , NativeExperimentReactNativeClientSpec
#endif
                                               >
@end

@implementation ExperimentReactNativeClient {
  ExperimentReactNativeClientImpl *_implementation;
}

RCT_EXPORT_MODULE(ExperimentReactNativeClient)

- (instancetype)init {
  if (self = [super init]) {
    _implementation = [ExperimentReactNativeClientImpl new];
  }
  return self;
}

+ (BOOL)requiresMainQueueSetup {
  return NO;
}

RCT_EXPORT_METHOD(getApplicationContext:(RCTPromiseResolveBlock)resolve
                  reject:(RCTPromiseRejectBlock)reject) {
  [_implementation getApplicationContext:resolve rejecter:reject];
}

#ifdef RCT_NEW_ARCH_ENABLED
- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params {
  return std::make_shared<facebook::react::NativeExperimentReactNativeClientSpecJSI>(params);
}
#endif

@end
