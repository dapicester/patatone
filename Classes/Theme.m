//
//  Theme.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/23/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Theme.h"
#import "CCSprite.h"
#import "Item.h"

@implementation Theme

@synthesize name;
@synthesize background;
@synthesize character;
@synthesize items;

- (id) init {
	if ( (self = [super init]) ) {
		self.items = [[NSMutableArray new] autorelease];
	} 
	return self;
}

- (void) dealloc {
	[self.name release];
	self.name = nil;
	
	self.background = nil;
	self.character = nil;
	self.items = nil;
	
	[super dealloc];
}

@end
