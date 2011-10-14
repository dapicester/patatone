//
//  CustomSprite.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "CustomSprite.h"

#import "CCSpriteFrameCache.h"


@implementation CustomSprite

@synthesize soundfile;


+ (CustomSprite*) spriteWithName:(NSString*)name andSound:(NSString*)sound {	
	CustomSprite* sprite = nil;
	@try {
		// load from frame cache
		sprite = [self spriteWithFrame:name andSound:sound];
	} @catch (NSException * e) {
		NSLog(@"no item in frame cache, loading from image");
		// load from image
		sprite = [self spriteWithImage:name andSound:sound];
	}
	return sprite;
}

+ (CustomSprite*) spriteWithImage:(NSString*)image andSound:(NSString*)sound {
	CustomSprite* sprite = nil;
	if ((sprite = [[[super alloc] initWithFile:image] autorelease])) {
		sprite.soundfile = sound;
	}
	return sprite;
}

+ (CustomSprite*) spriteWithFrame:(NSString*)name andSound:(NSString*)sound {
	CustomSprite* sprite = nil;
	if ((sprite = [[[super alloc] initWithSpriteFrameName:name] autorelease])) {
		sprite.soundfile = sound;
	}
	return sprite;
}


- (CGPoint) initialPosition {
	return initialPosition;
}

- (void) setInitialPosition:(CGPoint)pos {
	initialPosition = pos;
	self.position = initialPosition;
}


- (void) dealloc {
	[soundfile release];
	soundfile = nil;
	[super dealloc];
}


@end
