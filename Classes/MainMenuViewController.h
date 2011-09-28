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

- (IBAction) howtoTapped:(id)sender;
- (IBAction) playTapped:(id)sender;
- (IBAction) changeThemeTapped:(id)sender;
- (IBAction) settingsTapped:(id)sender;
- (IBAction) aboutTapped:(id)sender;
- (IBAction) galleryTapped:(id)sender;

@end
