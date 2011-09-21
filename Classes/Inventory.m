//
//  Inventory.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Inventory.h"


@implementation Inventory
@synthesize items;
@synthesize backgrounds;

- (id) init {
	if ((self = [super init])) {
		self.items = [[[NSMutableArray alloc] init] autorelease];
		self.backgrounds = [[[NSMutableArray alloc] init] autorelease];
	}
	return self;
}

- (void) dealloc {
	self.items = nil;
	self.backgrounds = nil;
	[super dealloc];
}

@end
