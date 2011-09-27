//
//  Theme.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/23/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>

@class CCSprite;
@class Item;

/**
 A Patatone theme.
 Each theme is composed of a background, a character and a set of items.
 */
@interface Theme : NSObject {
	NSString* name;
	CCSprite* background;
	Item* character;
	NSMutableArray* items;
}

@property (nonatomic, retain) NSString* name;
@property (nonatomic, retain) CCSprite* background;
@property (nonatomic, retain) Item* character;
@property (nonatomic, retain) NSMutableArray* items;

@end
