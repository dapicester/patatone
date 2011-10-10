//
//  SpriteSheetLoader.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/27/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "SpriteSheetLoader.h"
#import "CCSpriteBatchNode.h"
#import "CCSpriteFrameCache.h"
#import "CCTexture2D.h"

@implementation SpriteSheetLoader

+ (CCSpriteBatchNode*) loadSpritesWithFile:(NSString*)list andImage:(NSString*)image {
	[[CCSpriteFrameCache sharedSpriteFrameCache] addSpriteFramesWithFile:list];
	[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_RGBA8888];
	return [CCSpriteBatchNode batchNodeWithFile:image];
}

+ (CCSpriteBatchNode*) loadSpritesForTheme:(NSString*)name {
	// file names defaults to [name]-items.plist and [name]-items.png
	NSString* plist = [NSString stringWithFormat:@"%@-items.plist", name];
	NSString* png = [NSString stringWithFormat:@"%@-items.png", name];
	return [self loadSpritesWithFile:plist andImage:png];
}

@end
