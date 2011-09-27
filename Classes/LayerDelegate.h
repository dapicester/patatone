//
//  LayerDelegate.h
//  Patatone
//
//  Created by Paolo D'Apice on 9/27/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <UIKit/UIKit.h>

@class CCSpriteBatchNode;
@class CCSprite;
@class Item;

/**
 Delegate protocol for cocos2d layer.
 */
@protocol LayerDelegate

- (void) setCharactersBatchNode:(CCSpriteBatchNode*)node;

- (void) setThemeBatchNode:(CCSpriteBatchNode*)node;

- (void) setBackground:(CCSprite*)sprite;

- (void) setCharacter:(Item*)item;

- (void) setItems:(NSArray*)items;

- (void) orderItems;

@end
