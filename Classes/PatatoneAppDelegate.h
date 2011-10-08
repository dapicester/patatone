//
//  PatatoneAppDelegate.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright Paolo D'Apice 2011. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface PatatoneAppDelegate : NSObject <UIApplicationDelegate> {
	UIWindow* window;
}

@property (nonatomic, retain) IBOutlet UIWindow* window;

@end
