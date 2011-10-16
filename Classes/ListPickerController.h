//
//  ListPickerController.h
//  Patatone
//
//  Created by Paolo D'Apice on 10/15/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ListPickerDelegate.h"


/**
 A custom controller showing a list of strings.
 */
@interface ListPickerController : UITableViewController {
	NSArray* items;
	
	id<ListPickerDelegate> delegate;
	UIPopoverController* popover;
}

@property (nonatomic, retain) NSArray* items;
@property (nonatomic, assign) id<ListPickerDelegate> delegate;

/// Display the list.
- (IBAction) showFromRect:(CGRect)rect inView:(UIView*)view animated:(BOOL)animated;

/// Hide the list.
- (void) dismissAnimated:(BOOL)animated;

@end
