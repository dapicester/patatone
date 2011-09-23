//
//  Inventory.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Inventory.h"


@implementation Inventory

@synthesize themes;

- (id) init {
	if ( (self = [super init]) ) {
		self.themes = [[NSMutableArray new] autorelease];
	}
	return self;
}

- (void) dealloc {
	self.themes = nil;
	[super dealloc];
}

@end
