//
//  PItem.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "CCSprite.h"

/**
 A Patatone item, i.e. a sprite with a sound.
 */
@interface Item : CCSprite {
	NSString* soundfile;
}
@property (nonatomic, copy) NSString* soundfile;

/**
 Factory method for items.
 Try to load from sprite frame cache and from image.
 */
+ (Item*) itemWithName:(NSString *)name sound:(NSString *)sound;

/// Factory method for items using image.
+ (Item*) itemWithImage:(NSString*)image sound:(NSString*)sound;

/// Factory method for items using sprite frame.
+ (Item*) itemWithFrame:(NSString*)name sound:(NSString*)sound;

@end
