//
//  ListPickerController.m
//  Patatone
//
//  Created by Paolo D'Apice on 10/15/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "ListPickerController.h"


@interface ListPickerController ()
@property (nonatomic, retain) UIPopoverController* popover;
@end


@implementation ListPickerController

@synthesize popover;
@synthesize items;
@synthesize delegate;

- (void) setup {
	self.items = [NSArray array]; 
	self.popover = [[UIPopoverController alloc] initWithContentViewController:self];	
}

- (id) initWithStyle:(UITableViewStyle)style {
	if ( (self = [super initWithStyle:style]) ) {
		[self setup];
	}
	return self;
}

- (void) viewDidLoad {
    [super viewDidLoad];
    self.clearsSelectionOnViewWillAppear = NO;
	self.contentSizeForViewInPopover = CGSizeMake(150, 115);
}

- (BOOL) shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    return YES;
}

- (NSInteger) numberOfSectionsInTableView:(UITableView*)tableView {
	return 1; // only one column
}

- (NSInteger) tableView:(UITableView*)tableView numberOfRowsInSection:(NSInteger)section {
    return items.count;
}

// Customize the appearance of table view cells.
- (UITableViewCell*) tableView:(UITableView*)tableView cellForRowAtIndexPath:(NSIndexPath*)indexPath {
    static NSString* CellIdentifier = @"Cell";
    UITableViewCell* cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
        cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier] autorelease];
    }
    
    NSString* current = [items objectAtIndex:indexPath.row];
	cell.textLabel.text = current;
#ifdef LITE_VERSION
    cell.textLabel.enabled = NO;
#endif
    return cell;
}

- (void) tableView:(UITableView*)tableView didSelectRowAtIndexPath:(NSIndexPath*)indexPath {
    if (delegate != nil) {
		NSString* current = [items objectAtIndex:indexPath.row];
		[delegate itemSelected:current];
	}
}

- (IBAction)showFromRect:(CGRect)rect inView:(UIView*)view animated:(BOOL)animated; {
	[popover presentPopoverFromRect:rect inView:view
		   permittedArrowDirections:UIPopoverArrowDirectionAny animated:animated];
}

- (void) dismissAnimated:(BOOL)animated {
	[popover dismissPopoverAnimated:animated];
}

- (void) dealloc {
	[items release];
	[popover release];
	self.delegate = nil;
    [super dealloc];
}


@end

