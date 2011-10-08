    //
//  MenuViewController.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/29/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "MenuViewController.h"


@implementation MenuViewController

- (void) viewWillAppear:(BOOL)animated {
	// TODO: hide navigation bar and use touch gesture to come back the main menu
	[self.navigationController setNavigationBarHidden:NO animated:animated];
	[super viewWillAppear:animated];
}

- (BOOL) shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
	// only landscape orientation is supported
    return UIInterfaceOrientationIsLandscape(interfaceOrientation);
}

/*
- (void) didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
}

- (void) viewDidUnload {
    [super viewDidUnload];
}

- (void) dealloc {
    [super dealloc];
}
 */

@end
