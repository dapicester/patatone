//
//  PItem.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Item.h"

@implementation Item
@synthesize soundfile;

+ (id) itemWithImage:(NSString*)image sound:(NSString*)sound {
	Item* item = nil;
	if ((item = [[[super alloc] initWithFile:image] autorelease])) {
		item.soundfile = sound;
	}
	return item;
}

- (void) dealloc {
	[soundfile release];
	soundfile = nil;
	[super dealloc];
}

@end
