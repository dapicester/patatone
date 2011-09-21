//
//  PItem.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/20/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "PItem.h"

@implementation PItem
@synthesize soundfile;
@synthesize demo;

+ (id) itemWithImage:(NSString*)image sound:(NSString*)sound {
	PItem* item = nil;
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
