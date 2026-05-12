//
//  SafariExtensionViewController.m
//  PageBriefV2 Extension
//
//  Created by Saad Zaki on 2026-05-06.
//

#import "SafariExtensionViewController.h"
#import <AppKit/AppKit.h>

@interface SafariExtensionViewController ()

@property (nonatomic, weak) IBOutlet NSTextField *pageInfoLabel;

@end

@implementation SafariExtensionViewController

+ (SafariExtensionViewController *)sharedController {
    static SafariExtensionViewController *sharedController = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedController = [[SafariExtensionViewController alloc] init];
        sharedController.preferredContentSize = NSMakeSize(500, 240);
    });
    return sharedController;
}

- (void)updateWithTitle:(NSString *)title URLString:(NSString *)URLString topOutlinks:(NSArray *)topOutlinks totalOutlinks:(NSNumber *)totalOutlinks {
    [self view];

    NSMutableString *outlinkText = [NSMutableString string];

    for (NSDictionary *outlink in topOutlinks) {
        [outlinkText appendFormat:@"%@x %@\n", outlink[@"count"], outlink[@"url"]];
    }

    self.pageInfoLabel.stringValue = [NSString stringWithFormat:@"Title: %@\nURL: %@\nOutlinks: %@\n\nTop outlinks:\n%@",
                                      title,
                                      URLString,
                                      totalOutlinks,
                                      outlinkText];
}

@end
