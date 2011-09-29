//
//  MainMenuViewController.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/26/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <UIKit/UIKit.h>

@class RootViewController;
@class AboutViewController;
@class HelpViewController;
@class SettingsViewController;
@class GalleryViewController;
#ifndef DEMO
@class ChangeThemeViewController;
#endif

@interface MainMenuViewController : UIViewController {
	RootViewController* rootViewController;
	AboutViewController* aboutViewController;
	HelpViewController* helpViewController;
	SettingsViewController* settingsViewController;
	GalleryViewController* galleryViewController;
#ifndef DEMO
	ChangeThemeViewController* changeThemeViewController;
#endif
}

@property (nonatomic, retain) RootViewController* rootViewController;
@property (nonatomic, retain) AboutViewController* aboutViewController;
@property (nonatomic, retain) HelpViewController* helpViewController;
@property (nonatomic, retain) SettingsViewController* settingsViewController;
@property (nonatomic, retain) GalleryViewController* galleryViewController;
#ifndef DEMO
@property (nonatomic, retain) ChangeThemeViewController* changeThemeViewController;
#endif

- (IBAction) howtoTapped:(id)sender;
- (IBAction) playTapped:(id)sender;
- (IBAction) changeThemeTapped:(id)sender;
- (IBAction) settingsTapped:(id)sender;
- (IBAction) aboutTapped:(id)sender;
- (IBAction) galleryTapped:(id)sender;

@end
