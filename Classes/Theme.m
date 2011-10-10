//
//  Theme.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/23/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Theme.h"

@implementation Theme

@synthesize name;
@synthesize items;

- (id) init {
	if ( (self = [super init]) ) {
		items = [NSMutableArray new];
	} 
	return self;
}

- (void) dealloc {
	[self.name release];
	[self.items release];
	[super dealloc];
}

- (void) addItem:(Item*)item {
	[items addObject:item];
}

- (void) clear {
	[items removeAllObjects];
}

@end
