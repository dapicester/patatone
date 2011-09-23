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
/// The sound file associated with this item.
@property (nonatomic, copy) NSString* soundfile;

/// Factory method for items.
+ (id) itemWithImage:(NSString*)image sound:(NSString*)sound;

@end
