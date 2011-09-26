//
//  MainMenuViewController.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/26/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <UIKit/UIKit.h>

@class RootViewController;

@interface MainMenuViewController : UIViewController {
	RootViewController* rootViewController;
}
@property (nonatomic, retain) RootViewController* rootViewController;

- (IBAction) playTapped:(id)sender;

@end
