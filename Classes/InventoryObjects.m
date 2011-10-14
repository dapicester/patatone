//
//  InventoryObjects.m
//  Patatone
//
//  Created by Paolo D'Apice on 10/10/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "InventoryObjects.h"


@implementation InventoryObject

@synthesize name;
@synthesize onlyLite;

- (void) dealloc {
	[name release];
	[super dealloc];
}

@end


#pragma mark InventoryCharacter

@implementation InventoryCharacter
@synthesize position;
@end


#pragma mark InventoryItem

@implementation InventoryItem
@synthesize imageFile;
@synthesize soundFile;
@synthesize position;

- (void) dealloc {
	[imageFile release];
	[soundFile release];
	[super dealloc];
}

@end


#pragma mark InventoryTheme

@implementation InventoryTheme
@synthesize items;

- (id) init {
	if ( (self = [super init]) ) {
		self.items = [NSMutableArray new];
	} 
	return self;
}

- (void) dealloc {
	[items release];
	[super dealloc];
}

@end

