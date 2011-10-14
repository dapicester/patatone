//
//  ItemSet.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/23/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "ItemSet.h"


@implementation ItemSet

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

- (void) addItem:(CustomSprite*)item {
	[items addObject:item];
}


@end
