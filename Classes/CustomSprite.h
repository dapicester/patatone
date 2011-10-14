//
//  CustomSprite.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreGraphics/CGGeometry.h>
#import "CCSprite.h"

/**
 A Patatone custom sprite.
 */
@interface CustomSprite : CCSprite {
	NSString* soundfile;
	CGPoint initialPosition;
}

@property (nonatomic, copy) NSString* soundfile;
@property (assign) CGPoint initialPosition;

/// Factory method. Try to load the sprite from frame cache and image.
+ (CustomSprite*) spriteWithName:(NSString*)name andSound:(NSString*)sound __attribute__((deprecated));

/// Factory method using image.
+ (CustomSprite*) spriteWithImage:(NSString*)image andSound:(NSString*)sound __attribute__((deprecated));

/// Factory method using frame.
+ (CustomSprite*) spriteWithFrame:(NSString*)name andSound:(NSString*)sound;

@end
