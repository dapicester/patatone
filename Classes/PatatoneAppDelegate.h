//
//  PatatoneAppDelegate.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import <UIKit/UIKit.h>

@class RootViewController;
@class Inventory;

@interface PatatoneAppDelegate : NSObject <UIApplicationDelegate> {
	UIWindow* window;
	RootViewController* viewController;
	Inventory* inventory;
}

@property (nonatomic, retain) UIWindow* window;
@property (nonatomic, retain) RootViewController* viewController;
@property (nonatomic, retain) Inventory* inventory;

@end
