    //
//  MainMenuViewController.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/26/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "MainMenuViewController.h"
#import "RootViewController.h"

@implementation MainMenuViewController

@synthesize rootViewController;

- (void) displayRootViewController {
	if (self.rootViewController == nil) {
		self.rootViewController = [[[RootViewController alloc] initWithNibName:nil bundle:nil] autorelease];
	}
	[self.navigationController pushViewController:rootViewController animated:YES];
}

- (IBAction) howtoTapped:(id)sender {
	NSLog(@"howtoTapped");
}

- (IBAction) playTapped:(id)sender {
	[self displayRootViewController];
}

- (IBAction) changeThemeTapped:(id)sender {
	NSLog(@"changeThemeTapped");
}

- (IBAction) settingsTapped:(id)sender {
	NSLog(@"settingsTapped");
}

- (IBAction) aboutTapped:(id)sender {
	NSLog(@"aboutTapped");
}

- (IBAction) galleryTapped:(id)sender {
	NSLog(@"galleryTapped");
}

- (void) viewWillAppear:(BOOL)animated {
    [self.navigationController setNavigationBarHidden:YES animated:animated];
    [super viewWillAppear:animated];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    return UIInterfaceOrientationIsLandscape(interfaceOrientation);
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
}

- (void)viewDidUnload {
    [super viewDidUnload];
}

- (void)dealloc {
	[rootViewController release];
	self.rootViewController = nil;
	
    [super dealloc];
}

@end
