//
//  SpriteSheetLoader.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/27/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//


#import <Foundation/Foundation.h>

@class CCSpriteBatchNode;

/**
 Load sprite sheets.
 */
@interface SpriteSheetLoader : NSObject

+ (CCSpriteBatchNode*) loadSpritesWithFile:(NSString*)list andImage:(NSString*)image;

+ (CCSpriteBatchNode*) loadSpritesForTheme:(NSString*)name;

@end
