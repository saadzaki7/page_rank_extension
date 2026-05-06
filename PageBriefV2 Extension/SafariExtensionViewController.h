//
//  SafariExtensionViewController.h
//  PageBriefV2 Extension
//
//  Created by Saad Zaki on 2026-05-06.
//

#import <SafariServices/SafariServices.h>

@interface SafariExtensionViewController : SFSafariExtensionViewController

+ (SafariExtensionViewController *)sharedController;

@end
