//
//  PItem.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "cocos2d.h"

/// A potato item.
@interface PItem : CCSprite {
	NSString* soundfile;
	bool demo;
}
/// The sound file associated with this item.
@property (nonatomic, copy) NSString* soundfile;
/// Flag for items available only in demo
@property (nonatomic, assign) bool demo;

/// Factory method for items.
+ (id) itemWithImage:(NSString*)image sound:(NSString*)sound;

@end
