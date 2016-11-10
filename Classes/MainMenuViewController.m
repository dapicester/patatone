//
//  MainMenuViewController.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/26/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "MainMenuViewController.h"

#import "RootViewController.h"
#import "AboutViewController.h"
#import "HelpViewController.h"
#import "SettingsViewController.h"
#import "ChangeThemeViewController.h"

#import "MBProgressHUD.h"


@implementation MainMenuViewController

@synthesize rootViewController;
@synthesize aboutViewController;
@synthesize helpViewController;
@synthesize settingsViewController;
@synthesize changeThemeViewController;

#pragma mark Utility methods

- (void) showViewController:(UIViewController*)controller {
	[self.navigationController pushViewController:controller animated:YES];
}

- (void) showPatatoneLayer:(id)arg {
	if (self.rootViewController == nil) {
		self.rootViewController = [[RootViewController new] autorelease];
		self.rootViewController.menu = self;
	}
	[self showViewController:rootViewController];
}

static const NSTimeInterval DELAY = 0.1;

#pragma mark Action implementations

- (IBAction) howtoTapped:(id)sender {
	if (self.helpViewController == nil) {
		self.helpViewController = [[HelpViewController new] autorelease];
	}
	[self showViewController:helpViewController];
}

- (IBAction) playTapped:(id)sender {
	if (self.rootViewController == nil) {
		MBProgressHUD* hud = [MBProgressHUD showHUDAddedTo:self.view animated:YES];
        hud.labelText = @"Loading...";
        [self performSelector:@selector(showPatatoneLayer:) withObject:nil afterDelay:DELAY];
	} else {
		[self showPatatoneLayer:nil];
	}
}

- (IBAction) changeThemeTapped:(id)sender {
	if (self.changeThemeViewController == nil) {
		self.changeThemeViewController = [[ChangeThemeViewController new] autorelease];
	}
	[self showViewController:changeThemeViewController];
}

- (IBAction) settingsTapped:(id)sender {
	if (self.settingsViewController == nil) {
		self.settingsViewController = [[SettingsViewController new] autorelease];
	}
	[self showViewController:settingsViewController];
}

- (IBAction) aboutTapped:(id)sender {
	if (self.aboutViewController == nil) {
		self.aboutViewController = [[AboutViewController new] autorelease];
	}
	[self showViewController:aboutViewController];
}

- (void) viewWillAppear:(BOOL)animated {
	[MBProgressHUD hideHUDForView:self.view animated:NO];
	[self.navigationController setNavigationBarHidden:YES animated:animated];
	[super viewWillAppear:animated];
}

- (BOOL) shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    return UIInterfaceOrientationIsLandscape(interfaceOrientation);
}

- (void)dealloc {
	[rootViewController release];
	[aboutViewController release];
	[helpViewController release];
	[settingsViewController release];
	[changeThemeViewController release];
    [super dealloc];
}

@end
