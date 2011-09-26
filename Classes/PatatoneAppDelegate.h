//
//  PatatoneAppDelegate.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import <UIKit/UIKit.h>

@class RootViewController;

@interface PatatoneAppDelegate : NSObject <UIApplicationDelegate> {
	UIWindow* window;
	RootViewController* viewController;
}

@property (nonatomic, retain) IBOutlet UIWindow* window;
@property (nonatomic, retain) RootViewController* viewController;

@end
