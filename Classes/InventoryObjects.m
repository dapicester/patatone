//
//  InventoryObjects.m
//  Patatone
//
//  Created by Paolo D'Apice on 10/10/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "InventoryObjects.h"


#pragma mark Character 

@implementation InventoryObject

@synthesize name;
@synthesize onlyLite;

- (void) dealloc {
	[name release];
	[super dealloc];
}

@end


#pragma mark Character

@implementation InventoryCharacter
@end


#pragma mark Item

@implementation InventoryItem
@synthesize imageFile;
@synthesize soundFile;
@synthesize position;
@end


#pragma mark Theme

@implementation InventoryTheme
@synthesize items;
@end

