//
//  SafariExtensionHandler.m
//  PageBriefV2 Extension
//
//  Created by Saad Zaki on 2026-05-06.
//

#import "SafariExtensionHandler.h"

#import "SafariExtensionViewController.h"

@interface SafariExtensionHandler ()

@end

@implementation SafariExtensionHandler

- (void)beginRequestWithExtensionContext:(NSExtensionContext *)context {
    NSExtensionItem *request = context.inputItems.firstObject;

    NSUUID *profile;
    if (@available(iOS 17.0, macOS 14.0, *)) {
        profile = request.userInfo[SFExtensionProfileKey];
    } else {
        profile = request.userInfo[@"profile"];
    }

    NSLog(@"The extension received a request for profile: %@", profile.UUIDString ?: @"none");
}

- (void)messageReceivedWithName:(NSString *)messageName fromPage:(SFSafariPage *)page userInfo:(NSDictionary *)userInfo {

    dispatch_async(dispatch_get_main_queue(), ^{
        SafariExtensionViewController *controller = [SafariExtensionViewController sharedController];
        [controller updateWithTitle:userInfo[@"title"]
                           URLString:userInfo[@"url"]
                         topOutlinks:userInfo[@"topOutlinks"]
                       totalOutlinks:userInfo[@"totalOutlinks"]];
    });
}

- (void)toolbarItemClickedInWindow:(SFSafariWindow *)window {
    NSLog(@"The extension's toolbar item was clicked");
}

- (void)popoverWillShowInWindow:(SFSafariWindow *)window {
    [window getActiveTabWithCompletionHandler:^(SFSafariTab *activeTab) {
        [activeTab getActivePageWithCompletionHandler:^(SFSafariPage *activePage) {
            [activePage dispatchMessageToScriptWithName:@"GetPageText" userInfo:@{ @"maxLinks": @8 }];
        }];
    }];
}

- (void)validateToolbarItemInWindow:(SFSafariWindow *)window validationHandler:(void (^)(BOOL enabled, NSString *badgeText))validationHandler {
    validationHandler(YES, nil);
}

- (SFSafariExtensionViewController *)popoverViewController {
    return [SafariExtensionViewController sharedController];
}

@end
