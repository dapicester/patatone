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
#import "GalleryViewController.h"
#ifndef DEMO
#import "ChangeThemeViewController.h"
#endif

@implementation MainMenuViewController

@synthesize rootViewController;
@synthesize aboutViewController;
@synthesize helpViewController;
@synthesize settingsViewController;
@synthesize galleryViewController;
#ifndef DEMO
@synthesize changeThemeViewController;
#endif

- (void) showViewController:(UIViewController*)controller {
	[self.navigationController pushViewController:controller animated:YES];
}

- (IBAction) howtoTapped:(id)sender {
	if (self.helpViewController == nil) {
		self.helpViewController = [[HelpViewController new] autorelease];
	}
	[self showViewController:helpViewController];
}

- (IBAction) playTapped:(id)sender {
	if (self.rootViewController == nil) {
		self.rootViewController = [[[RootViewController alloc] initWithNibName:nil bundle:nil] autorelease];
	}
	[self showViewController:rootViewController];
}

- (IBAction) changeThemeTapped:(id)sender {
#ifndef DEMO
	if (self.changeThemeViewController == nil) {
		self.changeThemeViewController = [[[ChangeThemeViewController alloc] initWithNibName:nil bundle:nil] autorelease];
	}
	[self showViewController:changeThemeViewController];
#else
	// TODO: display message and eventually allow to buy full version
	UIAlertView* alert = [[UIAlertView alloc] initWithTitle:NSLocalizedString(@"DEMO Version", @"")
													message:NSLocalizedString(@"Themes are available in the full version.", @"") 
												   delegate:self 
										  cancelButtonTitle:NSLocalizedString(@"OK", @"")
										  otherButtonTitles:nil];
	[alert show];
	[alert release];
	return;
#endif
}

- (IBAction) settingsTapped:(id)sender {
	if (self.settingsViewController == nil) {
		self.settingsViewController = [[[SettingsViewController alloc] initWithNibName:nil bundle:nil] autorelease];
	}
	[self showViewController:settingsViewController];
}

- (IBAction) aboutTapped:(id)sender {
	if (self.aboutViewController == nil) {
		self.aboutViewController = [[[AboutViewController alloc] initWithNibName:nil bundle:nil] autorelease];
	}
	[self showViewController:aboutViewController];
}

- (IBAction) galleryTapped:(id)sender {
	if (self.galleryViewController == nil) {
		self.galleryViewController = [[[GalleryViewController alloc] initWithNibName:nil bundle:nil] autorelease];
	}
	[self showViewController:galleryViewController];
}

- (void) viewWillAppear:(BOOL)animated {
	[self.navigationController setNavigationBarHidden:YES animated:animated];
	[super viewWillAppear:animated];
}

- (BOOL) shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    return UIInterfaceOrientationIsLandscape(interfaceOrientation);
}

- (void)dealloc {
	[rootViewController release];
	self.rootViewController = nil;
	[aboutViewController release];
	self.aboutViewController = nil;
	[helpViewController release];
	self.helpViewController = nil;
	[settingsViewController release];
	self.helpViewController = nil;
	[galleryViewController release];
	self.galleryViewController = nil;
#ifndef DEMO
	[changeThemeViewController release];
	self.changeThemeViewController = nil;
#endif
    [super dealloc];
}

@end
