//
//  Theme.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/23/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

// FIXME: rename into ItemSet

@class Item;

/**
 A Patatone item set.
 */
@interface Theme : NSObject {
	NSString* name;
	NSMutableArray* items;
}

@property (nonatomic, retain) NSString* name;
@property (nonatomic, retain, readonly) NSMutableArray* items;

/// Add an item to the set.
- (void) addItem:(Item*)item;

/// Remove all the items in the set;
- (void) clear;

@end
