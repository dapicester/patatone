//
//  PItem.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Item.h"
#import "CCSpriteFrameCache.h"

@implementation Item

@synthesize soundfile;
//@synthesize initialPosition;

+ (Item*) itemWithName:(NSString *)name sound:(NSString *)sound {	
	Item* item = nil;
	@try {
		// load from frame cache
		item = [self itemWithFrame:name sound:sound];
	} @catch (NSException * e) {
		NSLog(@"no item in frame cache, loading from image");
		// load from image
		item = [self itemWithImage:name sound:sound];
	}
	return item;
}

+ (Item*) itemWithImage:(NSString*)image sound:(NSString*)sound {
	Item* item = nil;
	if ((item = [[[super alloc] initWithFile:image] autorelease])) {
		item.soundfile = sound;
	}
	return item;
}

+ (Item*) itemWithFrame:(NSString*)name sound:(NSString*)sound {
	Item* item = nil;
	if ((item = [[[super alloc] initWithSpriteFrameName:name] autorelease])) {
		item.soundfile = sound;
	}
	return item;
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
